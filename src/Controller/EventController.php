<?php

namespace App\Controller;

use App\Entity\Event;
use App\Enum\EventType;
use App\Repository\EventRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

#[Route('/event')]
final class EventController extends AbstractController
{
#[Route(name: 'app_event_index', methods: ['GET'])]
public function index(EventRepository $eventRepository, Request $request): Response
{
    $type = $request->query->get('type');

    if ($type) {
        $events = $eventRepository->findBy(['type' => \App\Enum\EventType::from($type)]);
    } else {
        $events = $eventRepository->findAll();
    }

    return $this->render('event/index.html.twig', [
        'events' => $events,
        'selectedType' => $type,
    ]);
}

    #[Route('/new', name: 'app_event_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $em): Response
    {
        $event = new Event();

        if ($request->isMethod('POST')) {
            $event->setName($request->request->get('name'));
            $event->setEventsDate(new \DateTime($request->request->get('eventsDate')));
            $event->setDescriiption($request->request->get('descriiption'));
            $event->setImage($request->request->get('image'));
            $event->setCapacity((int)$request->request->get('capacity'));
            $event->setEmail($request->request->get('email'));
            $event->setPhone((int)$request->request->get('phone'));
            $event->setAddress($request->request->get('address'));
            $event->setEventsUrl($request->request->get('eventsUrl'));
            $event->setType(EventType::from($request->request->get('type')));

            $em->persist($event);
            $em->flush();

            return $this->redirectToRoute('app_event_index');
        }

        return $this->render('event/new.html.twig', [
            'event' => $event
        ]);
    }

    #[Route('/{id}', name: 'app_event_show', methods: ['GET'])]
    public function show(Event $event): Response
    {
        return $this->render('event/show.html.twig', [
            'event' => $event,
        ]);
    }

    #[Route('/{id}/edit', name: 'app_event_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Event $event, EntityManagerInterface $em): Response
    {
        if ($request->isMethod('POST')) {
            $event->setName($request->request->get('name'));
            $event->setEventsDate(new \DateTime($request->request->get('eventsDate')));
            $event->setDescriiption($request->request->get('descriiption'));
            $event->setImage($request->request->get('image'));
            $event->setCapacity((int)$request->request->get('capacity'));
            $event->setEmail($request->request->get('email'));
            $event->setPhone((int)$request->request->get('phone'));
            $event->setAddress($request->request->get('address'));
            $event->setEventsUrl($request->request->get('eventsUrl'));
            $event->setType(EventType::from($request->request->get('type')));

            $em->flush();

            return $this->redirectToRoute('app_event_index');
        }

        return $this->render('event/edit.html.twig', [
            'event' => $event
        ]);
    }

    #[Route('/{id}', name: 'app_event_delete', methods: ['POST'])]
    public function delete(Request $request, Event $event, EntityManagerInterface $em): Response
    {
        if ($this->isCsrfTokenValid('delete' . $event->getId(), $request->request->get('_token'))) {
            $em->remove($event);
            $em->flush();
        }

        return $this->redirectToRoute('app_event_index');
    }

    
}
