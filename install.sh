#!/bin/bash
ddev composer install
ddev composer require drush/drush -W

ddev drush site:install --account-name=admin --account-pass=admin -y

ddev composer require   drupal/admin_toolbar   drupal/pathauto   drupal/token   drupal/redirect   drupal/webform   drupal/devel   drupal/metatag   drupal/environment_indicator   drupal/stage_file_proxy   drupal/twig_tweak

ddev drush en admin_toolbar admin_toolbar_tools pathauto redirect webform devel twig_tweak metatag environment_indicator stage_file_proxy -y

ddev drush cset pathauto.pattern.node.title pattern '/[node:title]' -y

ddev launch $(ddev drush uli)
