namespace Timbre {
    public class ClippedBin : Adw.Bin {
        public int clip_bottom { get; set; default = 0; }

        construct {
            this.notify["clip-bottom"].connect (() => {
                this.queue_draw ();
            });
        }

        public override void snapshot (Gtk.Snapshot snapshot) {
            if (this.clip_bottom <= 0) {
                base.snapshot (snapshot);
                return;
            }

            int visible_h = this.get_height () - this.clip_bottom;
            if (visible_h <= 0) {
                return;
            }

            var rect = Graphene.Rect ().init (0, 0, this.get_width (), visible_h);
            snapshot.push_clip (rect);
            base.snapshot (snapshot);
            snapshot.pop ();
        }
    }
}
