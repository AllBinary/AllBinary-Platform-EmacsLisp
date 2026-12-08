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
;;;; package org.allbinary.logic.math

(defclass PrimitiveLongSingleton (JObject)
  ((f_UNK :initform nil)
   (f_NUMBER_ARRAY :initform nil)
   (f_NUMBER_CHAR_ARRAY :initform nil)
   (f_NUMBER_CHAR_ARRAYS :initform nil)
   (f_ZERO :initform nil)))

(defvar PrimitiveLongSingleton.jcell_instance :jnone)
(defun PrimitiveLongSingleton.jstatic_instance ()
  (when (eq PrimitiveLongSingleton.jcell_instance :jnone) (setq PrimitiveLongSingleton.jcell_instance nil) (setq PrimitiveLongSingleton.jcell_instance (PrimitiveLongSingleton.jnew_0)))
  PrimitiveLongSingleton.jcell_instance)
(defun PrimitiveLongSingleton.jset_instance (value) (setq PrimitiveLongSingleton.jcell_instance value))
(gv-define-simple-setter PrimitiveLongSingleton.jstatic_instance PrimitiveLongSingleton.jset_instance)

(defun PrimitiveLongSingleton.jnew_0 ()
  (let ((this (make-instance 'PrimitiveLongSingleton)))
    (PrimitiveLongSingleton.jinit_0 this)
    this))

(defun PrimitiveLongSingleton.jinit_0 (this)
    (setf (slot-value this 'f_UNK) (vector ?U ?n ?k))
    (setf (slot-value this 'f_NUMBER_ARRAY) (vector 0 1 2 3 4 5 6 7 8 9))
    (setf (slot-value this 'f_NUMBER_CHAR_ARRAY) (vector ?0 ?1 ?2 ?3 ?4 ?5 ?6 ?7 ?8 ?9))
    (setf (slot-value this 'f_NUMBER_CHAR_ARRAYS) (vector (vector ?0) (vector ?1) (vector ?2) (vector ?3) (vector ?4) (vector ?5) (vector ?6) (vector ?7) (vector ?8) (vector ?9)))
    (setf (slot-value this 'f_ZERO) (vector (aref (JR.lexicalField this 'f_NUMBER_CHAR_ARRAY) 0)))
  this)

    
(defun PrimitiveLongSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveLongSingleton.jstatic_instance)))))

    
(unless (fboundp 'jm_getNumberFromChar_1) (cl-defgeneric jm_getNumberFromChar_1 (this p1)))
(cl-defmethod jm_getNumberFromChar_1 ((this PrimitiveLongSingleton) l_numberAsChar)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_NUMBER_CHAR_ARRAY)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (= (aref (JR.lexicalField this 'f_NUMBER_CHAR_ARRAY) l_index) l_numberAsChar)
                (progn
                (cl-return-from jreturn (aref (JR.lexicalField this 'f_NUMBER_ARRAY) l_index)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_appendchar_1 (jm_append_1 (StringMaker.jnew_0) "numberAsChar was not in array: ") l_numberAsChar)))))))


(JR.classPackage "PrimitiveLongSingleton" "org.allbinary.logic.math")

