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
;;;; package org.allbinary.game.part

(defclass PartFactoryInterface (JObject)
  ())

(defun PartFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PartFactoryInterface)))
    (PartFactoryInterface.jinit_0 this)
    this))

(defun PartFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PartFactoryInterface) l_sourceLayerInterface l_relativeRelationship)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "PartFactoryInterface" "org.allbinary.game.part")

