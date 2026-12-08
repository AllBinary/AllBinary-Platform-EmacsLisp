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
;;;; package org.allbinary.util

(defclass BasicArrayListUtil (JObject)
  ((f_NULL_ARRAY_OF_ARRAY :initform nil)
   (f_myRandomFactory :initform nil)
   (f_immutableInstance :initform nil)))

(defvar BasicArrayListUtil.jcell_instance :jnone)
(defun BasicArrayListUtil.jstatic_instance ()
  (when (eq BasicArrayListUtil.jcell_instance :jnone) (setq BasicArrayListUtil.jcell_instance nil) (setq BasicArrayListUtil.jcell_instance (BasicArrayListUtil.jnew_0)))
  BasicArrayListUtil.jcell_instance)
(defun BasicArrayListUtil.jset_instance (value) (setq BasicArrayListUtil.jcell_instance value))
(gv-define-simple-setter BasicArrayListUtil.jstatic_instance BasicArrayListUtil.jset_instance)

(defun BasicArrayListUtil.jnew_0 ()
  (let ((this (make-instance 'BasicArrayListUtil)))
    (BasicArrayListUtil.jinit_0 this)
    this))

(defun BasicArrayListUtil.jinit_0 (this)
    (setf (slot-value this 'f_NULL_ARRAY_OF_ARRAY) (JR.newArray nil 0 0))
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
    (setf (slot-value this 'f_immutableInstance) (ImmutableBasicArrayList.jnew_2 "Immutable" 0))
  this)

    
(defun BasicArrayListUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicArrayListUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getRandom_1) (cl-defgeneric jm_getRandom_1 (this p1)))
(cl-defmethod jm_getRandom_1 ((this BasicArrayListUtil) l_list)
  (let (l_i_random)
    (cl-block jreturn
        (setf l_i_random (jm_getRandomIndex_1 this l_list))
        (cl-return-from jreturn (aref (slot-value l_list 'f_objectArray) l_i_random)))))

    
(unless (fboundp 'jm_getRandomIndex_1) (cl-defgeneric jm_getRandomIndex_1 (this p1)))
(cl-defmethod jm_getRandomIndex_1 ((this BasicArrayListUtil) l_list)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (jm_size_0 l_list))))))

    
(unless (fboundp 'jm_reverse_1) (cl-defgeneric jm_reverse_1 (this p1)))
(cl-defmethod jm_reverse_1 ((this BasicArrayListUtil) l_list)
  (let (l_lastMinusOneIndex l_temp l_size l_secondSwapIndex l_index)
    (cl-block jreturn
        (setf l_lastMinusOneIndex (JR.i32 (- (jm_size_0 l_list) 2)))
        (setf l_temp nil)
        (setf l_size (JR.idiv l_lastMinusOneIndex 2))
        (setf l_secondSwapIndex 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (<= l_index l_size)
                (cl-block jcontinue
            (setf l_secondSwapIndex (JR.i32 (- l_lastMinusOneIndex l_index)))
            (setf l_temp (jm_removeAt_1 l_list l_index))
            (jm_addAt_2 l_list l_index (jm_removeAt_1 l_list l_secondSwapIndex))
            (jm_addAt_2 l_list (JR.i32 (+ l_secondSwapIndex 1)) l_temp))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_log_1) (cl-defgeneric jm_log_1 (this p1)))
(cl-defmethod jm_log_1 ((this BasicArrayListUtil) l_list)
  (let (l_S_LABEL l_size l_stringBuffer l_usedList l_index)
    (cl-block jreturn
        (setf l_S_LABEL " s: ")
        (setf l_size (jm_size_0 l_list))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL))
        (jm_appendint_1 l_stringBuffer l_size)
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_usedList (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_append_1 l_stringBuffer l_S_LABEL)
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_usedList)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getImmutableInstance_0) (cl-defgeneric jm_getImmutableInstance_0 (this)))
(cl-defmethod jm_getImmutableInstance_0 ((this BasicArrayListUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_immutableInstance)))))

    
(defun BasicArrayListUtil.jm_main_1 (l_args)
  (let (l_commonPhoneStrings l_list)
    (cl-block jreturn
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (setf l_list (BasicArrayListD.jnew_0))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_ONE))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_TWO))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_THREE))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_FOUR))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_FIVE))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_SIX))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_SEVEN))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_EIGHT))
        (jm_add_1 l_list (slot-value l_commonPhoneStrings 'f_NINE))
        (jm_reverse_1 (BasicArrayListUtil.jm_getInstance_0) l_list)
        (JR.println (jm_toString_0 l_list)))))


(JR.classPackage "BasicArrayListUtil" "org.allbinary.util")

