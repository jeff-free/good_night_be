# README

This is a "good night" application, providing users with a way to track when they go to bed and when they wake up.
Please go to [Product dev board](https://github.com/users/jeff-free/projects/1) for more details. Each pull request corresponds to a task in the board.

# Setup
* Ruby version: `3.4.1`
* Rails version: `8.1.0.alpha`

# Docs
* [Changelog](docs/changelog.md)
* [Product dev board](https://github.com/users/jeff-free/projects/1)
* [Test methodology](docs/test_methodology.md)

# Implementation notes:
Followings are my personal preferences, which are not necessarily the best practices.

* As long as this is a side project, I prefer to use as few gems as possible.
  * For example, I do not use JSON API serializers related gems, simply because we don't need it for now.
* I prefer not to pre-optimize the codebase with too many abstractions or design patterns. Pre-optimization does not make sense to me in real world IMHO.
* In real world, we usually find a way to document the codebase, especially the API endopints, e.g. Postman or Swagger.
In this side project, I think it's sufficient to simpley put the API documents in each tasks and PRs.
* For now, I don't see the necessity to use any kind of CI/CD pipeline, which is usually used in real world.
* In my humble opinion, the cache is not necessary for this side project so far. I tend to use it only when the performance is a obvious issue, which does not seem to be the case for now.

### Thank you!
I appreciate your time and effort to read this README.
Please let me know if you have any suggestions or improvements. Thank you!
