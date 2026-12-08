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
;;;; package admin.taghelpers

(defclass AdminConfigurationRequestHelperFactory (TagHelperFactory)
  ((f_logUtil :initform nil)))

    
(defun AdminConfigurationRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'AdminConfigurationRequestHelperFactory)))
    (AdminConfigurationRequestHelperFactory.jinit_0 this)
    this))

(defun AdminConfigurationRequestHelperFactory.jinit_0 (this)
  (JR.superInit "TagHelperFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AdminConfigurationRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (AdminConfigurationRequestHelper.jnew_2 l_hashMap l_pageContext))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AdminConfigurationRequestHelperFactory" "TagHelperFactory")


(JR.classPackage "AdminConfigurationRequestHelperFactory" "admin.taghelpers")

