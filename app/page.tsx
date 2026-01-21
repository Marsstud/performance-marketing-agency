import Navigation from "@/components/Navigation";
import Hero from "@/components/Hero";
import Benefits from "@/components/Benefits";
import HowItWorks from "@/components/HowItWorks";
import Calculator from "@/components/Calculator";
import CaseStudies from "@/components/CaseStudies";
import LeadForm from "@/components/LeadForm";

export default function Home() {
  return (
    <main className="min-h-screen">
      <Navigation />
      <Hero />
      <Benefits />
      <HowItWorks />
      <Calculator />
      <CaseStudies />
      <LeadForm />
    </main>
  );
}
