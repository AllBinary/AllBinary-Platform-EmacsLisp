;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package workflows.template.data

(defclass BasicWorkFlow (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_abeClientInformation :initform nil)
   (f_validationDomNodeInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)))

(JR.registerInterfaces (quote BasicWorkFlow) (quote (WorkFlowInterface )))

    
(defun BasicWorkFlow.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'BasicWorkFlow)))
    (BasicWorkFlow.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun BasicWorkFlow.jinit_2 (this l_propertiesHashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_WORKFLOW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties: " (jm_toString_0 l_propertiesHashMap)) this "BasicWorkFlow()")))
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_propertiesHashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_validationDomNodeInterface) (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_propertiesHashMap l_pageContext))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (jm_getPropertiesHashMap_0 this) (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_propertiesHashMap)))))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pageContext)))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this BasicWorkFlow))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_WORKFLOW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
        (if (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_validationDomNodeInterface)))
            (progn
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_view_0 (JR.lexicalField this 'f_validationDomNodeInterface)))
            (cl-return-from jreturn (JR.str (TagSupport.jstatic_EVAL_BODY_INCLUDE))))
            (progn
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_validationInfo_0 (JR.lexicalField this 'f_validationDomNodeInterface)))
            (cl-return-from jreturn (JR.str (TagSupport.jstatic_SKIP_BODY))))))))
(JR.inheritStatics "BasicWorkFlow" "WorkFlowInterface")


(JR.classPackage "BasicWorkFlow" "workflows.template.data")

