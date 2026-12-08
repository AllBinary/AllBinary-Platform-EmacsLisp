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
;;;; package org.allbinary.business.user.password

(defclass Password (JObject)
  ((f_logUtil :initform nil)
   (f_password :initform nil)))

    
(defun Password.jnew_1 (l_password)
  (let ((this (make-instance 'Password)))
    (Password.jinit_1 this l_password)
    this))

(defun Password.jinit_1 (this l_password)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_password)))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this Password) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_value))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this Password))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_password)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Password))
  (let (l_commonStrings l_valid)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Password: " (JR.lexicalField this 'f_password)) this (slot-value l_commonStrings 'f_IS_VALID))))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_password) 6 (UserData.jstatic_MAXLEN)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATION))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Password is invalid" this (slot-value l_commonStrings 'f_IS_VALID))))
                (setf l_valid nil)))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" "Password" (slot-value l_commonStrings 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getValidationInfo_0) (cl-defgeneric jm_getValidationInfo_0 (this)))
(cl-defmethod jm_getValidationInfo_0 ((this Password))
  (let (l_stringUtil)
    (cl-block jreturn
        (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_password) 6 (UserData.jstatic_MAXLEN)))
            (progn
            (cl-return-from jreturn "Please enter a Password with more than 6 characters.<br />")))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (cl-return-from jreturn (slot-value l_stringUtil 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_toVector_1) (cl-defgeneric jm_toVector_1 (this p1)))
(cl-defmethod jm_toVector_1 ((this Password) l_secret)
  (let (l_random l_vector)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_password)))
        (setf l_random (jm_nextInt_1 (Random.jnew_0) (SuperCrypt.jstatic_KEYMAX)))
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_toString_0 l_random))
        (jm_add_1 l_vector l_secret)
        (jm_add_1 l_vector (jm_encrypt_1 (SuperCrypt.jnew_1 l_random) (JR.lexicalField this 'f_password)))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_toHashMap_1) (cl-defgeneric jm_toHashMap_1 (this p1)))
(cl-defmethod jm_toHashMap_1 ((this Password) l_secret)
  (let (l_values l_random)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_password)))
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_random (jm_nextInt_1 (Random.jnew_0) (SuperCrypt.jstatic_KEYMAX)))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION) (jm_toString_0 l_random))
        (jm_put_2 l_values (UserData.jstatic_SECRET) l_secret)
        (jm_put_2 l_values (UserData.jstatic_PASSWORD) (jm_encrypt_1 (SuperCrypt.jnew_1 l_random) (JR.lexicalField this 'f_password)))
        (cl-return-from jreturn l_values))))


(JR.classPackage "Password" "org.allbinary.business.user.password")

