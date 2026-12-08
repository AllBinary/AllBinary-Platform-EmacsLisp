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
;;;; package org.allbinary.game.rand

;Do not use in client code for money related things.
(defclass MyRandomFactory (JObject)
  ((f_mathUtil :initform nil)
   (f_rand :initform nil)))

(defvar MyRandomFactory.jcell_instance :jnone)
(defun MyRandomFactory.jstatic_instance ()
  (when (eq MyRandomFactory.jcell_instance :jnone) (setq MyRandomFactory.jcell_instance nil) (setq MyRandomFactory.jcell_instance (MyRandomFactory.jnew_0)))
  MyRandomFactory.jcell_instance)
(defun MyRandomFactory.jset_instance (value) (setq MyRandomFactory.jcell_instance value))
(gv-define-simple-setter MyRandomFactory.jstatic_instance MyRandomFactory.jset_instance)

    
(defun MyRandomFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MyRandomFactory.jstatic_instance)))))

    
(defun MyRandomFactory.jnew_0 ()
  (let ((this (make-instance 'MyRandomFactory)))
    (MyRandomFactory.jinit_0 this)
    this))

(defun MyRandomFactory.jinit_0 (this)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rand) (Random.jnew_1 (JR.currentTimeMillis)))))
  this)

    
(unless (fboundp 'jm_setSeed_1) (cl-defgeneric jm_setSeed_1 (this p1)))
(cl-defmethod jm_setSeed_1 ((this MyRandomFactory) l_seed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rand) (Random.jnew_1 l_seed)))))

    
(unless (fboundp 'jm_getNextInt_1) (cl-defgeneric jm_getNextInt_1 (this p1)))
(cl-defmethod jm_getNextInt_1 ((this MyRandomFactory) l_range)
  (let (l_div)
    (cl-block jreturn
        (setf l_div (JR.i32 (+ (JR.idiv (Integer.jstatic_MAX_VALUE) l_range) 1)))
        (cl-return-from jreturn (JR.idiv (jm_nextInt_0 (JR.lexicalField this 'f_rand)) l_div)))))

    
(unless (fboundp 'jm_getAbsoluteNextInt_1) (cl-defgeneric jm_getAbsoluteNextInt_1 (this p1)))
(cl-defmethod jm_getAbsoluteNextInt_1 ((this MyRandomFactory) l_range)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (jm_getNextInt_1 this l_range))))))

    
(unless (fboundp 'jm_getAbsoluteNextIntAllowZero_1) (cl-defgeneric jm_getAbsoluteNextIntAllowZero_1 (this p1)))
(cl-defmethod jm_getAbsoluteNextIntAllowZero_1 ((this MyRandomFactory) l_range)
  (let ()
    (cl-block jreturn
        (if (= l_range 0)
            (progn
            (cl-return-from jreturn 0))
            (progn
            (cl-return-from jreturn (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (jm_getNextInt_1 this l_range))))))))

    
(unless (fboundp 'jm_shuffle_1) (cl-defgeneric jm_shuffle_1 (this p1)))
(cl-defmethod jm_shuffle_1 ((this MyRandomFactory) l_intArray)
  (let ()
    (cl-block jreturn
        (jm_shuffleTotal_2 this l_intArray (JR.i32 (* (length l_intArray) 7))))))

    
(unless (fboundp 'jm_shuffleTotal_2) (cl-defgeneric jm_shuffleTotal_2 (this p1 p2)))
(cl-defmethod jm_shuffleTotal_2 ((this MyRandomFactory) l_intArray l_shuffleTotal)
  (let (l_size l_randomIndex l_randomIndex2 l_value l_index)
    (cl-block jreturn
        (setf l_size (length l_intArray))
        (setf l_randomIndex 0)
        (setf l_randomIndex2 0)
        (setf l_value 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_shuffleTotal)
                (cl-block jcontinue
            (setf l_randomIndex (jm_getAbsoluteNextIntAllowZero_1 this l_size))
            (setf l_randomIndex2 (jm_getAbsoluteNextIntAllowZero_1 this l_size))
            (setf l_value (aref l_intArray l_randomIndex))
            (setf (aref l_intArray l_randomIndex) (aref l_intArray l_randomIndex2))
            (setf (aref l_intArray l_randomIndex2) l_value))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_shuffle2_2) (cl-defgeneric jm_shuffle2_2 (this p1 p2)))
(cl-defmethod jm_shuffle2_2 ((this MyRandomFactory) l_intArray l_intArray2)
  (let ()
    (cl-block jreturn
        (jm_shuffle2Total_3 this l_intArray l_intArray2 (JR.i32 (* (length l_intArray) 7))))))

    
(unless (fboundp 'jm_shuffle2Total_3) (cl-defgeneric jm_shuffle2Total_3 (this p1 p2 p3)))
(cl-defmethod jm_shuffle2Total_3 ((this MyRandomFactory) l_intArray l_intArray2 l_shuffleTotal)
  (let (l_size l_randomIndex l_randomIndex2 l_value l_value2 l_index)
    (cl-block jreturn
        (setf l_size (length l_intArray))
        (setf l_randomIndex 0)
        (setf l_randomIndex2 0)
        (setf l_value 0)
        (setf l_value2 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_shuffleTotal)
                (cl-block jcontinue
            (setf l_randomIndex (jm_getAbsoluteNextIntAllowZero_1 this l_size))
            (setf l_randomIndex2 (jm_getAbsoluteNextIntAllowZero_1 this l_size))
            (setf l_value (aref l_intArray l_randomIndex))
            (setf l_value2 (aref l_intArray2 l_randomIndex))
            (setf (aref l_intArray l_randomIndex) (aref l_intArray l_randomIndex2))
            (setf (aref l_intArray l_randomIndex2) l_value)
            (setf (aref l_intArray2 l_randomIndex) (aref l_intArray2 l_randomIndex2))
            (setf (aref l_intArray2 l_randomIndex2) l_value2))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(defun MyRandomFactory.jm_main_1 (l_args)
  (let (l_randomFactory l_stringBuilder l_commonSeps l_size2 l_index l_intArray l_intArray2 l_size l_found l_index2)
    (cl-block jreturn
        (setf l_randomFactory (MyRandomFactory.jm_getInstance_0))
        (setf l_stringBuilder (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_size2 100)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (jm_append_1 (jm_appendint_1 l_stringBuilder (jm_getAbsoluteNextInt_1 l_randomFactory 3)) (slot-value l_commonSeps 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.println (jm_toString_0 l_stringBuilder))
        (jm_delete_2 l_stringBuilder 0 (jm_length_0 l_stringBuilder))
        (setf l_intArray (JR.tagArray "I" (JR.newArray 0 52)))
        (setf l_intArray2 (JR.tagArray "I" (JR.newArray 0 52)))
        (setf l_size (length l_intArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_intArray l_index) l_index)
            (setf (aref l_intArray2 l_index) l_index))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_shuffle2_2 l_randomFactory l_intArray l_intArray2)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 (jm_appendint_1 l_stringBuilder (aref l_intArray l_index)) (slot-value l_commonSeps 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.println (jm_toString_0 l_stringBuilder))
        (jm_delete_2 l_stringBuilder 0 (jm_length_0 l_stringBuilder))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 (jm_appendint_1 l_stringBuilder (aref l_intArray2 l_index)) (slot-value l_commonSeps 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.println (jm_toString_0 l_stringBuilder))
        (setf l_found nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_found nil)
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size)
                    (cl-block jcontinue
                (if (= (aref l_intArray l_index2) l_index)
                    (progn
                    (setf l_found t))))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (if (not l_found)
                (progn
                (JR.throw (JR.newException "RuntimeException")))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "MyRandomFactory" "org.allbinary.game.rand")

