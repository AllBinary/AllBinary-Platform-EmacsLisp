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
;;;; package org.allbinary.game.ag.layer.pickup.life

(defclass LifeLayerCircularStaticPool (AllBinaryLayerCircularPool)
  ())

    
(defun LifeLayerCircularStaticPool.jnew_2 (l_allbinaryLayerFactoryInterface l_total)
  (let ((this (make-instance 'LifeLayerCircularStaticPool)))
    (LifeLayerCircularStaticPool.jinit_2 this l_allbinaryLayerFactoryInterface l_total)
    this))

(defun LifeLayerCircularStaticPool.jinit_2 (this l_allbinaryLayerFactoryInterface l_total)
  (JR.superInit "AllBinaryLayerCircularPool" 0 this)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AllBinaryLayerCircularPool) (function jm_initAllBinaryLayerCircularPool_2) this l_allbinaryLayerFactoryInterface l_total)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this LifeLayerCircularStaticPool) l_sourceLayerInterface)
  (let (l_lifeLayer l_lifeInterfaceCompositeInterface l_lifeInterface)
    (cl-block jreturn
        (setf l_lifeLayer (jm_getNextInstance_0 this))
        (setf l_lifeInterfaceCompositeInterface l_sourceLayerInterface)
        (setf l_lifeInterface (jm_getLifeInterface_0 l_lifeInterfaceCompositeInterface))
        (jm_visit_1 l_lifeLayer l_lifeInterface))))
(JR.inheritStatics "LifeLayerCircularStaticPool" "AllBinaryLayerCircularPool")


(JR.classPackage "LifeLayerCircularStaticPool" "org.allbinary.game.ag.layer.pickup.life")

