import React from "react";
import { Grid2, Typography } from "@mui/material";
import attCourseLogo from "../assets/images/att_course_logo.svg";
import appleCourseLogo from "../assets/images/apple_course_logo.png";

// Keys match the `attribution` enum values in app/models/concerns/attributable.rb
const ATTRIBUTIONS = {
  att: { logo: attCourseLogo, alt: "AT&T", label: "Made Possible By:" },
  apple: { logo: appleCourseLogo, alt: "Apple", label: null },
};

const ContributorAttribution = ({ attribution }) => {
  const config = ATTRIBUTIONS[attribution];
  if (!config) return null;

  return (
    <Grid2 container display="flex" direction="column">
      {config.label && <Typography variant="caption">{config.label}</Typography>}
      <img src={config.logo} alt={config.alt} />
    </Grid2>
  );
};

export default ContributorAttribution;
