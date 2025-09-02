<?php

$EM_CONF[$_EXTKEY] = [
    'title' => 'Site package',
    'description' => 'Starter sitepackage',
    'category' => 'templates',
    'author' => 'YourOrg',
    'state' => 'stable',
    'author_email' => 'devs@yourorg.local',
    'constraints' => [
        'depends' => [
            'typo3' => '12.x'
        ],
    ],
];
