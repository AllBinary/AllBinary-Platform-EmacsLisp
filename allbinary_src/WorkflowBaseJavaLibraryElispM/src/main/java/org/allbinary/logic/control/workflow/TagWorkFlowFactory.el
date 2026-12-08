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
;;;; package org.allbinary.logic.control.workflow

(defclass TagWorkFlowFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TagWorkFlowFactory.jcell_instance :jnone)
(defun TagWorkFlowFactory.jstatic_instance ()
  (when (eq TagWorkFlowFactory.jcell_instance :jnone) (setq TagWorkFlowFactory.jcell_instance nil) (setq TagWorkFlowFactory.jcell_instance (TagWorkFlowFactory.jnew_0)))
  TagWorkFlowFactory.jcell_instance)
(defun TagWorkFlowFactory.jset_instance (value) (setq TagWorkFlowFactory.jcell_instance value))
(gv-define-simple-setter TagWorkFlowFactory.jstatic_instance TagWorkFlowFactory.jset_instance)

    
(defun TagWorkFlowFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TagWorkFlowFactory.jstatic_instance)))))

    
(defun TagWorkFlowFactory.jnew_0 ()
  (let ((this (make-instance 'TagWorkFlowFactory)))
    (TagWorkFlowFactory.jinit_0 this)
    this))

(defun TagWorkFlowFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this TagWorkFlowFactory) l_abeClientInformation l_propertiesHashMap l_pageContext)
  (let (l_workFlowClassName l_params l_classes l_stringBuffer l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_workFlowClassName (jm_get_1 l_propertiesHashMap (DynamicObjectData.jstatic_NAME)))
            (setf l_params (JR.newArray nil 2))
            (setf l_classes (JR.newArray nil 2))
            (setf (aref l_classes 0) (JR.className l_propertiesHashMap))
            (setf (aref l_classes 1) (jm_getClass_2 (AbeFactory.jm_getInstance_0) l_abeClientInformation "javax.servlet.jsp.PageContext"))
            (setf (aref l_params 0) l_propertiesHashMap)
            (setf (aref l_params 1) l_pageContext)
            (cl-return-from jreturn (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_workFlowClassName l_classes l_params))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_workFlowClassName (jm_get_1 l_propertiesHashMap (DynamicObjectData.jstatic_NAME)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failed To Get Instance: ")
                (jm_append_1 l_stringBuffer l_workFlowClassName)
                (jm_append_1 l_stringBuffer "->")
                (jm_append_1 l_stringBuffer (JR.className (TagWorkFlowFactory.jstatic_instance)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_workFlowClassName (jm_get_1 l_propertiesHashMap (DynamicObjectData.jstatic_NAME)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failed To Get Instance: ")
                (jm_append_1 l_stringBuffer l_workFlowClassName)
                (jm_append_1 l_stringBuffer "->")
                (jm_append_1 l_stringBuffer (JR.className (TagWorkFlowFactory.jstatic_instance)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TagWorkFlowFactory" "org.allbinary.logic.control.workflow")

