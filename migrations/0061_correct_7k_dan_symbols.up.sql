-- The symbols on the artwork of Jinjin's current courses. Omega was on a Zenith course that was replaced.
UPDATE dans SET symbol = 'ψ' WHERE ladder IN ('7k', '7k_ln') AND name = 'Azimuth';
UPDATE dans SET symbol = 'ζ' WHERE ladder IN ('7k', '7k_ln') AND name = 'Zenith';
