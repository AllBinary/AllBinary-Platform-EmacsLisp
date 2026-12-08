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
;;;; package org.allbinary.game.input

(defclass TestInputExample (JObject)
  ((f_testValue :initform 0)))

(JR.registerInterfaces (quote TestInputExample) (quote (TestInputInterface )))

(defun TestInputExample.jnew_0 ()
  (let ((this (make-instance 'TestInputExample)))
    (TestInputExample.jinit_0 this)
    this))

(defun TestInputExample.jinit_0 (this)
    
  this)

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testValue) (JR.i32 (+ (JR.lexicalField this 'f_testValue) 1))))))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testValue) (JR.i32 (- (JR.lexicalField this 'f_testValue) 1))))))

    
(unless (fboundp 'jm_strafeLeft_0) (cl-defgeneric jm_strafeLeft_0 (this)))
(cl-defmethod jm_strafeLeft_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_strafeRight_0) (cl-defgeneric jm_strafeRight_0 (this)))
(cl-defmethod jm_strafeRight_0 ((this TestInputExample))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this TestInputExample) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this TestInputExample) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "TestInputExample" "TestInputInterface")


(JR.classPackage "TestInputExample" "org.allbinary.game.input")

