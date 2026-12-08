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
;;;; package views

;Replace when validation node is added
(defclass ValidationOnlyTempUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar ValidationOnlyTempUtil.jcell_instance :jnone)
(defun ValidationOnlyTempUtil.jstatic_instance ()
  (when (eq ValidationOnlyTempUtil.jcell_instance :jnone) (setq ValidationOnlyTempUtil.jcell_instance nil) (setq ValidationOnlyTempUtil.jcell_instance (ValidationOnlyTempUtil.jnew_0)))
  ValidationOnlyTempUtil.jcell_instance)
(defun ValidationOnlyTempUtil.jset_instance (value) (setq ValidationOnlyTempUtil.jcell_instance value))
(gv-define-simple-setter ValidationOnlyTempUtil.jstatic_instance ValidationOnlyTempUtil.jset_instance)

    
(defun ValidationOnlyTempUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ValidationOnlyTempUtil.jstatic_instance)))))

    
(defun ValidationOnlyTempUtil.jnew_0 ()
  (let ((this (make-instance 'ValidationOnlyTempUtil)))
    (ValidationOnlyTempUtil.jinit_0 this)
    this))

(defun ValidationOnlyTempUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_view_1) (cl-defgeneric jm_view_1 (this p1)))
(cl-defmethod jm_view_1 ((this ValidationOnlyTempUtil) l_validationComponentInterface)
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 (jm_getTransformInfoInterface_0 l_validationComponentInterface))) this "view()")))
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "ValidationOnlyTempUtil" "views")

