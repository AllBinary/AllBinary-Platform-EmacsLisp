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
;;;; package org.allbinary.logic.string

(defclass StringValidationUtil (JObject)
  ((f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

(defvar StringValidationUtil.jcell_instance :jnone)
(defun StringValidationUtil.jstatic_instance ()
  (when (eq StringValidationUtil.jcell_instance :jnone) (setq StringValidationUtil.jcell_instance nil) (setq StringValidationUtil.jcell_instance (StringValidationUtil.jnew_0)))
  StringValidationUtil.jcell_instance)
(defun StringValidationUtil.jset_instance (value) (setq StringValidationUtil.jcell_instance value))
(gv-define-simple-setter StringValidationUtil.jstatic_instance StringValidationUtil.jset_instance)

    
(defun StringValidationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StringValidationUtil.jstatic_instance)))))

    
(defun StringValidationUtil.jnew_0 ()
  (let ((this (make-instance 'StringValidationUtil)))
    (StringValidationUtil.jinit_0 this)
    this))

(defun StringValidationUtil.jinit_0 (this)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_containsSpaces_1) (cl-defgeneric jm_containsSpaces_1 (this p1)))
(cl-defmethod jm_containsSpaces_1 ((this StringValidationUtil) l_value)
  (let ()
    (cl-block jreturn
        (if (>= (JR.indexOf l_value 32) 0)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isNumber_1) (cl-defgeneric jm_isNumber_1 (this p1)))
(cl-defmethod jm_isNumber_1 ((this StringValidationUtil) l_value)
  (let (l_numberOfDecimalPoints l_digit l_index)
    (cl-block jreturn
        (setf l_numberOfDecimalPoints 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_value))
                (cl-block jcontinue
            (setf l_digit (JR.charAt l_value l_index))
            (if (and (not (jm_isNumberFromChar_1 this l_digit)) (/= l_digit ?\.))
                (progn
                (cl-return-from jreturn nil)))
            (if (= l_digit ?\.)
                (progn
                (setf l_numberOfDecimalPoints (JR.i32 (+ l_numberOfDecimalPoints 1)))
                (if (> l_numberOfDecimalPoints 1)
                    (progn
                    (cl-return-from jreturn nil))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isNumberFromChar_1) (cl-defgeneric jm_isNumberFromChar_1 (this p1)))
(cl-defmethod jm_isNumberFromChar_1 ((this StringValidationUtil) l_digit)
  (let ()
    (cl-block jreturn
        (if (and (and (and (and (and (and (and (and (and (/= l_digit ?0) (/= l_digit ?1)) (/= l_digit ?2)) (/= l_digit ?3)) (/= l_digit ?4)) (/= l_digit ?5)) (/= l_digit ?6)) (/= l_digit ?7)) (/= l_digit ?8)) (/= l_digit ?9))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValidRequired_3) (cl-defgeneric jm_isValidRequired_3 (this p1 p2 p3)))
(cl-defmethod jm_isValidRequired_3 ((this StringValidationUtil) l_value l_min l_max)
  (let ()
    (cl-block jreturn
        (if (or (< (length l_value) l_min) (> (length l_value) l_max))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValidRequiredNumber_3) (cl-defgeneric jm_isValidRequiredNumber_3 (this p1 p2 p3)))
(cl-defmethod jm_isValidRequiredNumber_3 ((this StringValidationUtil) l_value l_min l_max)
  (let ()
    (cl-block jreturn
        (if (or (or (jm_isEmpty_1 this l_value) (< (length l_value) l_min)) (> (length l_value) l_max))
            (progn
            (cl-return-from jreturn nil)))
        (if (not (jm_isNumber_1 this l_value))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValidNotRequired_3) (cl-defgeneric jm_isValidNotRequired_3 (this p1 p2 p3)))
(cl-defmethod jm_isValidNotRequired_3 ((this StringValidationUtil) l_value l_min l_max)
  (let ()
    (cl-block jreturn
        (if (> (length l_value) 0)
            (progn
            (if (or (< (length l_value) l_min) (> (length l_value) l_max))
                (progn
                (cl-return-from jreturn nil)))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValidNotRequiredNumber_3) (cl-defgeneric jm_isValidNotRequiredNumber_3 (this p1 p2 p3)))
(cl-defmethod jm_isValidNotRequiredNumber_3 ((this StringValidationUtil) l_value l_min l_max)
  (let ()
    (cl-block jreturn
        (if (> (length l_value) 0)
            (progn
            (if (or (or (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_value (slot-value (JR.lexicalField this 'f_stringUtil) 'f_NULL_STRING)) 0) (< (length l_value) l_min)) (> (length l_value) l_max))
                (progn
                (cl-return-from jreturn nil)))
            (if (not (jm_isNumber_1 this l_value))
                (progn
                (cl-return-from jreturn nil)))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isEmpty_1) (cl-defgeneric jm_isEmpty_1 (this p1)))
(cl-defmethod jm_isEmpty_1 ((this StringValidationUtil) l_string)
  (let ()
    (cl-block jreturn
        (if (and (/= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_string (slot-value (JR.lexicalField this 'f_stringUtil) 'f_NULL_STRING)) 0) (/= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_string (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)) 0))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))


(JR.classPackage "StringValidationUtil" "org.allbinary.logic.string")

