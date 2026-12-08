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
;;;; package org.allbinary.logic.java.number

(defclass LongUtil (JObject)
  ())

    
(defun LongUtil.jnew_0 ()
  (let ((this (make-instance 'LongUtil)))
    (LongUtil.jinit_0 this)
    this))

(defun LongUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LongUtil.jm_fillIn_1 (l_end)
  (let (l_frameStringBuffer l_commonPhoneStrings l_size l_index)
    (cl-block jreturn
        (setf l_frameStringBuffer (StringMaker.jnew_0))
        (if (< (jm_length_0 l_frameStringBuffer) (LongData.jstatic_MAX_LONG_LENGTH))
            (progn
            (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
            (setf l_size (JR.i32 (- (LongData.jstatic_MAX_LONG_LENGTH) (jm_length_0 l_frameStringBuffer))))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_append_1 l_frameStringBuffer (slot-value l_commonPhoneStrings 'f_ZERO)))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (jm_append_1 l_frameStringBuffer l_end)
        (cl-return-from jreturn (jm_toString_0 l_frameStringBuffer)))))


(JR.classPackage "LongUtil" "org.allbinary.logic.java.number")

