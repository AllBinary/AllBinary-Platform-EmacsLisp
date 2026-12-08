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
;;;; package org.allbinary.game.ag.life

(defclass LifeVisitorInterface (JObject)
  ())

(defun LifeVisitorInterface.jnew_0 ()
  (let ((this (make-instance 'LifeVisitorInterface)))
    (LifeVisitorInterface.jinit_0 this)
    this))

(defun LifeVisitorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LifeVisitorInterface) l_lifeInterface)
  (JR.throw (JR.newException "AbstractMethodError" "visit")))


(JR.classPackage "LifeVisitorInterface" "org.allbinary.game.ag.life")

