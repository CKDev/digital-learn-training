import React from "react";
import { Grid2, Typography } from "@mui/material";
import attCourseLogo from "../assets/images/att_course_logo.svg";
import appleCourseLogo from "../assets/images/apple_course_logo.png";

// Keys match the `attribution` enum values in app/models/concerns/attributable.rb
// `style` is optional; logos without one render at their natural size.
const ATTRIBUTIONS = {
  att: { logo: attCourseLogo, alt: "AT&T", label: "Made Possible By:" },
  apple: {
    logo: appleCourseLogo,
    alt: "Apple",
    label: null,
    style: { maxWidth: 50, maxHeight: 50 },
  },
};

const ContributorAttribution = ({ attribution }) => {
  const config = ATTRIBUTIONS[attribution];
  if (!config) return null;

  return (
    <Grid2 container display="flex" direction="column">
      {config.label && <Typography variant="caption">{config.label}</Typography>}
      <img src={config.logo} alt={config.alt} style={config.style} />
    </Grid2>
  );
};

export default ContributorAttribution;
