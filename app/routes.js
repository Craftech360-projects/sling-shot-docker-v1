exports = module.exports = function(app) {
	app.get('/', function(req, res, next) {
		res.render('index.html', { title: 'Slingshot App – BHT' });
	});

	app.get('/photos', function(req, res, next) {
		res.render('photos.html', { title: 'Print Photos – Slingshot App – BHT' });
	});

	app.get('/print', function(req, res, next) {
		app.db.users.findOne({_id: req.param('id')}, function(err, user) {
			res.render('print.html', { title: 'Print User – Slingshot App – BHT', user: user});
		});
	});

	return app;
};