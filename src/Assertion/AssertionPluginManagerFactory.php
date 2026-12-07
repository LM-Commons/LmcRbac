<?php

declare(strict_types=1);

namespace Lmc\Rbac\Assertion;

use Lmc\Rbac\Options\ModuleOptions;
use Psr\Container\ContainerExceptionInterface;
use Psr\Container\ContainerInterface;
use Psr\Container\NotFoundExceptionInterface;

final class AssertionPluginManagerFactory
{
    /**
     * @throws ContainerExceptionInterface
     * @throws NotFoundExceptionInterface
     */
    public function __invoke(ContainerInterface $container): AssertionPluginManager
    {
        $config = $container->get(ModuleOptions::class);

        /** @psalm-suppress MixedArgumentTypeCoercion */
        return new AssertionPluginManager($container, $config->getAssertionManager());
    }
}
