# Sustaina: Sustainability Tracking & Waste Management System
This database was designed as we were assinged the United Nation's Sustainability Development Goal 12, which is Responsible Consumption and Production. We designed a database for businesses to use to ensure the waste created from production can be reused, recycled, or donated. We also wanted to ensure they can track their own individual goals to create a more sustainable business.

## Weak Entities
The Organization is our main entity, which is linked to the weak entities it tracks, such as Record, TransportMethod, SustainabilityGoal, and others. For this reason it is restricted to a 1:N or 1:1 relationship with its weak entities.

## Strong Entities
The strong entities in our database are those that are used between multiple organizations, such as suggestions being globally used and suppliers being available to anyone in the application.

## Specializations
Rather than have duplicate relationships and attributes, we chose to have one distinct total specialization and one overlapping total specialization. It helps our database run more smoothly. This database design is handled via triggers and procedures in our physical database model.

## Testing
Our database was tested with a single procedure that runs 64 tests to ensure our constraints and database design hold strong.