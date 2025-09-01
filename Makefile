run:
	@uvicorn workoutapi.main:app --reload

	create-migrations:
		@PYTHONPATH=$PYTHONPATH:$(pwd) alembic revision --autogenerate -m $(d)

	run_migrations:
		PYTHONPATH=$PYTHONPATH:$(pwd) alembic upgrade head