enum OpenerId { trip, activity, item }

class OpenerContext {
  final String name;
  final String city;
  final String itemLabel;  
  final String? activity;    
  const OpenerContext({required this.name, required this.city, required this.itemLabel, this.activity});
}

class Opener {
  final OpenerId id;
  final String label;
  final bool needsActivity;
  final String Function(OpenerContext c) render;   
  const Opener({required this.id, required this.label, required this.needsActivity, required this.render});
}

class SentShell {
  final String toId;
  final String message;
  const SentShell({required this.toId, required this.message});
}


final List<Opener> openers = [
  Opener(
    id: OpenerId.trip,
    label: 'Plan something together',
    needsActivity: false,
    render: (c) => 'Your ${c.city} trip looks great. Want to plan something together?',
  ),
  Opener(
    id: OpenerId.activity,
    label: 'Suggest an activity',
    needsActivity: true,
    render: (c) => "I'd love to try ${c.activity} with you in ${c.city}.",
  ),
  Opener(
    id: OpenerId.item,
    label: 'Ask about what caught my eye',
    needsActivity: false,
    render: (c) => 'Your ${c.itemLabel} caught my eye. Tell me more?',
  ),
];

Opener openerById(OpenerId id) => openers.firstWhere((o) => o.id == id);

String buildFirstMessage(OpenerId id, OpenerContext c) => openerById(id).render(c);

bool isOpenerReady(OpenerId id, String? activity) {
  final opener = openerById(id);
  return !opener.needsActivity || activity != null;
}