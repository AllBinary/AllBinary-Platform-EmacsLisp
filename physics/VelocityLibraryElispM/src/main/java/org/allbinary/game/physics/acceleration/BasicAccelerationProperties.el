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
;;;; package org.allbinary.game.physics.acceleration

(defclass BasicAccelerationProperties (JObject)
  ((f_forward :initform 0)
   (f_reverse :initform 0)))

    
(defun BasicAccelerationProperties.jnew_2 (l_forward l_reverse)
  (let ((this (make-instance 'BasicAccelerationProperties)))
    (BasicAccelerationProperties.jinit_2 this l_forward l_reverse)
    this))

(defun BasicAccelerationProperties.jinit_2 (this l_forward l_reverse)
    
    
  (let ()
    (cl-block jreturn
        (jm_setForward_1 this l_forward)
        (jm_setReverse_1 this l_reverse)))
  this)

    
(unless (fboundp 'jm_setReverse_1) (cl-defgeneric jm_setReverse_1 (this p1)))
(cl-defmethod jm_setReverse_1 ((this BasicAccelerationProperties) l_reverse)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_reverse) l_reverse))))

    
(unless (fboundp 'jm_getReverse_0) (cl-defgeneric jm_getReverse_0 (this)))
(cl-defmethod jm_getReverse_0 ((this BasicAccelerationProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_reverse)))))

    
(unless (fboundp 'jm_setForward_1) (cl-defgeneric jm_setForward_1 (this p1)))
(cl-defmethod jm_setForward_1 ((this BasicAccelerationProperties) l_forward)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_forward) l_forward))))

    
(unless (fboundp 'jm_getForward_0) (cl-defgeneric jm_getForward_0 (this)))
(cl-defmethod jm_getForward_0 ((this BasicAccelerationProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_forward)))))


(JR.classPackage "BasicAccelerationProperties" "org.allbinary.game.physics.acceleration")

