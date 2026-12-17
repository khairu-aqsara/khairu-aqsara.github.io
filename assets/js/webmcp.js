(function () {
  var modelContext = document.modelContext || navigator.modelContext;
  if (!modelContext || typeof modelContext.registerTool !== 'function') return;

  var corpusUrl = new URL('/assets/data/searchcorpus.json', location.origin).href;
  var corpusPromise = null;

  function loadCorpus() {
    if (!corpusPromise) {
      corpusPromise = fetch(corpusUrl)
        .then(function (res) { return res.json(); })
        .then(function (items) {
          return items.filter(function (item) { return item.category !== 'page'; });
        });
    }
    return corpusPromise;
  }

  function asText(value) {
    return { content: [{ type: 'text', text: JSON.stringify(value, null, 2) }] };
  }

  function describe(item) {
    var url = new URL(item.url, location.origin).href;
    return {
      title: item.title,
      date: item.date,
      tags: item.category,
      url: url,
      markdown: url.replace(/\/$/, '') + '.md'
    };
  }

  modelContext.registerTool({
    name: 'search_posts',
    description: 'Search kuli-kode blog posts by keyword in title and tags. Posts are written in Bahasa Indonesia. Returns title, date, tags, page URL and markdown URL.',
    inputSchema: {
      type: 'object',
      properties: {
        query: { type: 'string', description: 'Keyword to look for, for example "php", "nextjs" or "security".' },
        limit: { type: 'integer', minimum: 1, maximum: 50, description: 'Maximum number of results. Default 10.' }
      },
      required: ['query']
    },
    annotations: { readOnlyHint: true },
    execute: function (args) {
      var terms = String(args.query || '').toLowerCase().split(/\s+/).filter(Boolean);
      var limit = Math.min(Math.max(parseInt(args.limit, 10) || 10, 1), 50);
      return loadCorpus().then(function (items) {
        var hits = items.filter(function (item) {
          var haystack = (item.title + ' ' + item.category).toLowerCase();
          return terms.every(function (term) { return haystack.indexOf(term) !== -1; });
        });
        return asText(hits.slice(0, limit).map(describe));
      });
    }
  });

  modelContext.registerTool({
    name: 'list_recent_posts',
    description: 'List the newest kuli-kode blog posts, newest first. Returns title, date, tags, page URL and markdown URL.',
    inputSchema: {
      type: 'object',
      properties: {
        limit: { type: 'integer', minimum: 1, maximum: 50, description: 'Maximum number of posts. Default 10.' }
      }
    },
    annotations: { readOnlyHint: true },
    execute: function (args) {
      var limit = Math.min(Math.max(parseInt(args && args.limit, 10) || 10, 1), 50);
      return loadCorpus().then(function (items) {
        return asText(items.slice(0, limit).map(describe));
      });
    }
  });
})();
