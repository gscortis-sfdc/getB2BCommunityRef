// Salesforce SE Demo Component to get Community Id
// To be used in custom Lightning Flows
// Import necessary classes
//
// GPS May 2025
//
global with sharing class getB2BCommunityRef {

    // Invocable method to retrieve communityId
    @InvocableMethod(label='Get Community ID' description='Returns the ID of the current community')
    global static List<OutputWrapper> getCommunityId() {
        List<OutputWrapper> outputList = new List<OutputWrapper>();
        Id communityId = Network.getNetworkId();
        
        OutputWrapper output = new OutputWrapper();
        output.communityId = communityId;
        outputList.add(output);
        
        return outputList;
    }
    
    // Wrapper class for output
    global class OutputWrapper {
        @InvocableVariable(label='Community ID' description='ID of the community')
        global Id communityId;
    }
}