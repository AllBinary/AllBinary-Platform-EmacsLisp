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
;;;; package org.allbinary.game.layer

(defclass GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory (JObject)
  ())

(defun GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)))
    (GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.jinit_0 this)
    this))

(defun GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory) l_level)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory))
  (JR.throw (JR.newException "AbstractMethodError" "size")))


(JR.classPackage "GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory" "org.allbinary.game.layer")

