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
;;;; package taghelpers

(defclass StoreTagWorkFlowHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_storeWorkFlowInterface :initform nil)))

    
(defun StoreTagWorkFlowHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'StoreTagWorkFlowHelper)))
    (StoreTagWorkFlowHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun StoreTagWorkFlowHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Properties: " (jm_toString_0 l_hashMap)) this "StoreTagWorkFlowHelper()")))
        (setf (JR.lexicalField this 'f_storeWorkFlowInterface) (jm_getInstance_3 (StoreTagWorkFlowFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_hashMap l_pageContext))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this StoreTagWorkFlowHelper))
  (let (l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Process" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
            (cl-return-from jreturn (jm_process_0 (JR.lexicalField this 'f_storeWorkFlowInterface)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to process workflow: ")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreTagWorkFlowHelper" "TagHelper")


(JR.classPackage "StoreTagWorkFlowHelper" "taghelpers")

