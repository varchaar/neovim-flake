interface CardWithSubsectionProps {
  subsection?: React.ReactNode;
  className?: string;
  children: React.ReactNode;
}

function CardWithSubsection({
  subsection,
  className,
  children,
}: CardWithSubsectionProps) {
  return (
    <Box className={cn(wrapper)}>
      <Card
        className={cn(
          "w-full not-last:rounded-b-none",
          className,
          names.card
        )}
      >
        {children}
      </Card>

      {subsection ? (
        <Box className={cn("rounded-b-md bg-zinc-50")}>
          {subsection}
        </Box>
      ) : null}
    </Box>
  );
}

CardWithSubsection.displayName = "CardWithSubsection";

export { CardWithSubsection };
