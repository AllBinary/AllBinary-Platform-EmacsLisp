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
;;;; package org.allbinary.business.user.username

(defclass UserName (JObject)
  ((f_logUtil :initform nil)
   (f_userName :initform nil)))

(defvar UserName.jcell_instance :jnone)
(defun UserName.jstatic_instance ()
  (when (eq UserName.jcell_instance :jnone) (setq UserName.jcell_instance nil) (setq UserName.jcell_instance (UserName.jnew_0)))
  UserName.jcell_instance)
(defun UserName.jset_instance (value) (setq UserName.jcell_instance value))
(gv-define-simple-setter UserName.jstatic_instance UserName.jset_instance)

    
(defun UserName.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UserName.jstatic_instance)))))

    
(defun UserName.jnew_0 ()
  (let ((this (make-instance 'UserName)))
    (UserName.jinit_0 this)
    this))

(defun UserName.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun UserName.jnew_1 (l_hashMap)
  (let ((this (make-instance 'UserName)))
    (UserName.jinit_1 this l_hashMap)
    this))

(defun UserName.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) (jm_get_1 l_hashMap (UserData.jstatic_USERNAME)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this UserName))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_isValid_1 this (JR.lexicalField this 'f_userName)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this "isUserNameValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this UserName))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this UserName) l_aUserName)
  (let (l_commonStrings l_booleanFactory l_valid)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
            (setf l_valid (slot-value l_booleanFactory 'f_TRUE))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "UserName: " l_aUserName) this (slot-value l_commonStrings 'f_IS_VALID))))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_aUserName 5 (UserData.jstatic_MAXLEN)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATION))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "UserName is invalid" this (slot-value l_commonStrings 'f_IS_VALID))))
                (setf l_valid (slot-value l_booleanFactory 'f_FALSE))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value l_commonStrings 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun UserName.jm_getValidationInfo_1 (l_aUserName)
  (let ()
    (cl-block jreturn
        (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_aUserName 5 (UserData.jstatic_MAXLEN)))
            (progn
            (cl-return-from jreturn "Please enter a User Name with more than 5 characters.<br/>")))
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))


(JR.classPackage "UserName" "org.allbinary.business.user.username")

