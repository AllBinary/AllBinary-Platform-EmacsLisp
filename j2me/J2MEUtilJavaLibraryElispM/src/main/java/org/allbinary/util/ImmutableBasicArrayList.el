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

(defclass ImmutableBasicArrayList (BasicArrayListS)
  ((f_name :initform nil)))

    
(defun ImmutableBasicArrayList.jnew_2 (l_name l_size)
  (let ((this (make-instance 'ImmutableBasicArrayList)))
    (ImmutableBasicArrayList.jinit_2 this l_name l_size)
    this))

(defun ImmutableBasicArrayList.jinit_2 (this l_name l_size)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicArrayListS" 1 this l_size)
     nil)
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this ImmutableBasicArrayList) l_e)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (JR.lexicalField this 'f_name) this)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_addAt_2) (cl-defgeneric jm_addAt_2 (this p1 p2)))
(cl-defmethod jm_addAt_2 ((this ImmutableBasicArrayList) l_index l_element)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (JR.lexicalField this 'f_name) this))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImmutableBasicArrayList))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))
(JR.inheritStatics "ImmutableBasicArrayList" "BasicArrayListS")


(JR.classPackage "ImmutableBasicArrayList" "org.allbinary.util")

