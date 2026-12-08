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
;;;; package views.admin.workflow

(defclass DeleteValidationView (WorkFlowView)
  ((f_logUtil :initform nil)
   (f_workFlowName :initform nil)))

(JR.registerInterfaces (quote DeleteValidationView) (quote (ValidationComponentInterface )))

    
(defun DeleteValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DeleteValidationView)))
    (DeleteValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun DeleteValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WorkFlowView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_workFlowName) (jm_getParameter_1 (jm_getRequest_0 (jm_getPageContext_0 this)) (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Name: " (JR.lexicalField this 'f_workFlowName)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null (JR.lexicalField this 'f_workFlowName))
                (progn
                (cl-return-from jreturn nil)))
            (if (null (jm_get_2 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_workFlowName) (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "WorkFlow does not exist." this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DeleteValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (null (JR.lexicalField this 'f_workFlowName))
                (progn
                (jm_append_1 l_stringBuffer "WorkFlow name is invalid<br />")))
            (if (null (jm_get_2 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_workFlowName) (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "WorkFlow does not exist." this "validationInfo()")))
                (jm_append_1 l_stringBuffer "WorkFlow does not exist<br />")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DeleteValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DeleteValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote WorkFlowView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "DeleteValidationView" "WorkFlowView")
(JR.inheritStatics "DeleteValidationView" "ValidationComponentInterface")


(JR.classPackage "DeleteValidationView" "views.admin.workflow")

