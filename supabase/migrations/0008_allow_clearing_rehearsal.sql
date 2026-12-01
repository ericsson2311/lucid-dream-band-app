-- "Probe löschen" leert die (einzige) Proben-Zeile, statt sie zu entfernen:
-- So greift der Trigger aus Migration 0005 (Zusagen zum alten Datum werden
-- gelöscht), und die "Neue Probe"-Benachrichtigung ignoriert ein leeres Datum.
-- Dafür muss rehearsal_date NULL sein dürfen – ist es das schon, ändert sich
-- hier nichts.
alter table public.next_rehearsal
  alter column rehearsal_date drop not null;
