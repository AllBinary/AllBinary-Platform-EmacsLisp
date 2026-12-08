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
;;;; package tags.workflow.processing.basic

;and remove the hidden fields
(defclass BasicWorkFlowTag (StoreWorkFlowTag)
  ((f_logUtil :initform nil)))

    
(defun BasicWorkFlowTag.jnew_0 ()
  (let ((this (make-instance 'BasicWorkFlowTag)))
    (BasicWorkFlowTag.jinit_0 this)
    this))

(defun BasicWorkFlowTag.jinit_0 (this)
  (JR.superInit "StoreWorkFlowTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this BasicWorkFlowTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (jm_put_2 (jm_getPropertiesHashMap_0 this) (DynamicObjectData.jstatic_NAME) "workflows.template.data.BasicStoreWorkFlow")
            (cl-return-from jreturn (JR.superCall (quote StoreWorkFlowTag) (function jm_doStartTag_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreWorkFlowTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasicWorkFlowTag" "StoreWorkFlowTag")


(JR.classPackage "BasicWorkFlowTag" "tags.workflow.processing.basic")

