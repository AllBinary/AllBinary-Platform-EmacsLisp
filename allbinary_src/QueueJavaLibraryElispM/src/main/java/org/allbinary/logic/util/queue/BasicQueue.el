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
;;;; package org.allbinary.logic.util.queue

(defclass BasicQueue (JObject)
  ((f_queueVector :initform nil)))

    
(defun BasicQueue.jnew_0 ()
  (let ((this (make-instance 'BasicQueue)))
    (BasicQueue.jinit_0 this)
    this))

(defun BasicQueue.jinit_0 (this)
    (setf (slot-value this 'f_queueVector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_offer_1) (cl-defgeneric jm_offer_1 (this p1)))
(cl-defmethod jm_offer_1 ((this BasicQueue) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_queueVector) l_anyType)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BasicQueue) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_queueVector) l_anyType))))

    
(unless (fboundp 'jm_removeLast_0) (cl-defgeneric jm_removeLast_0 (this)))
(cl-defmethod jm_removeLast_0 ((this BasicQueue))
  (let (l_anyType)
    (cl-block jreturn
        (setf l_anyType (jm_get_1 (JR.lexicalField this 'f_queueVector) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_queueVector)) 1))))
        (jm_remove_1 (JR.lexicalField this 'f_queueVector) l_anyType)
        (cl-return-from jreturn l_anyType))))


(JR.classPackage "BasicQueue" "org.allbinary.logic.util.queue")

