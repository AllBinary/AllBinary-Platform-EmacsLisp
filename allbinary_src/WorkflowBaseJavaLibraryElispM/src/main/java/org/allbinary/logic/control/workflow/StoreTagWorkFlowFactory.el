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

(defclass StoreTagWorkFlowFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar StoreTagWorkFlowFactory.jcell_instance :jnone)
(defun StoreTagWorkFlowFactory.jstatic_instance ()
  (when (eq StoreTagWorkFlowFactory.jcell_instance :jnone) (setq StoreTagWorkFlowFactory.jcell_instance nil) (setq StoreTagWorkFlowFactory.jcell_instance (StoreTagWorkFlowFactory.jnew_0)))
  StoreTagWorkFlowFactory.jcell_instance)
(defun StoreTagWorkFlowFactory.jset_instance (value) (setq StoreTagWorkFlowFactory.jcell_instance value))
(gv-define-simple-setter StoreTagWorkFlowFactory.jstatic_instance StoreTagWorkFlowFactory.jset_instance)

    
(defun StoreTagWorkFlowFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreTagWorkFlowFactory.jstatic_instance)))))

    
(defun StoreTagWorkFlowFactory.jnew_0 ()
  (let ((this (make-instance 'StoreTagWorkFlowFactory)))
    (StoreTagWorkFlowFactory.jinit_0 this)
    this))

(defun StoreTagWorkFlowFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this StoreTagWorkFlowFactory) l_abeClientInformation l_propertiesHashMap l_pageContext)
  (let (l_workFlowClassName l_stringBuffer l_commonStrings l_params l_classes)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_workFlowClassName (jm_get_1 l_propertiesHashMap (DynamicObjectData.jstatic_NAME)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Creating WorkFlow: ")
                (jm_append_1 l_stringBuffer l_workFlowClassName)
                (jm_append_1 l_stringBuffer "->")
                (jm_append_1 l_stringBuffer (JR.className (StoreTagWorkFlowFactory.jstatic_instance)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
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
                (jm_append_1 l_stringBuffer "Error Creating WorkFlow: ")
                (jm_append_1 l_stringBuffer l_workFlowClassName)
                (jm_append_1 l_stringBuffer "->")
                (jm_append_1 l_stringBuffer (JR.className (StoreTagWorkFlowFactory.jstatic_instance)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_workFlowClassName (jm_get_1 l_propertiesHashMap (DynamicObjectData.jstatic_NAME)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Error Creating WorkFlow: ")
                (jm_append_1 l_stringBuffer l_workFlowClassName)
                (jm_append_1 l_stringBuffer "->")
                (jm_append_1 l_stringBuffer (JR.className (StoreTagWorkFlowFactory.jstatic_instance)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "StoreTagWorkFlowFactory" "org.allbinary.logic.control.workflow")

