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

(defclass TestInputInterface (JObject)
  ())

(JR.registerInterfaces (quote TestInputInterface) (quote (PaintableInterface )))

(defun TestInputInterface.jnew_0 ()
  (let ((this (make-instance 'TestInputInterface)))
    (TestInputInterface.jinit_0 this)
    this))

(defun TestInputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "up")))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "down")))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "left")))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "right")))

    
(unless (fboundp 'jm_strafeLeft_0) (cl-defgeneric jm_strafeLeft_0 (this)))
(cl-defmethod jm_strafeLeft_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "strafeLeft")))

    
(unless (fboundp 'jm_strafeRight_0) (cl-defgeneric jm_strafeRight_0 (this)))
(cl-defmethod jm_strafeRight_0 ((this TestInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "strafeRight")))
(JR.inheritStatics "TestInputInterface" "PaintableInterface")


(JR.classPackage "TestInputInterface" "org.allbinary.game.input")

