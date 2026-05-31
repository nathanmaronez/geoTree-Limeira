$(document).ready(function () { // Execute after the DOM is ready
	$(document).on("refresh.cf_grid", "#logGrid", function refreshCB() {
		$("#logGrid tr td.json:contains('{')").each(function iterator(i, td) {
			var $td = $(td);
			var data = JSON.parse($td.html());
			$("<pre></pre>").jsonViewer(data, {collapsed: true}).appendTo($td.empty());
			$('#logGrid pre ul').hide();
		});
	});
});
