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
;;;; package org.allbinary.game.ag.layer.pickup.health

(defclass HealLayerCircularStaticPool (AllBinaryLayerCircularPool)
  ())

    
(defun HealLayerCircularStaticPool.jnew_2 (l_allbinaryLayerFactoryInterface l_total)
  (let ((this (make-instance 'HealLayerCircularStaticPool)))
    (HealLayerCircularStaticPool.jinit_2 this l_allbinaryLayerFactoryInterface l_total)
    this))

(defun HealLayerCircularStaticPool.jinit_2 (this l_allbinaryLayerFactoryInterface l_total)
  (JR.superInit "AllBinaryLayerCircularPool" 0 this)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AllBinaryLayerCircularPool) (function jm_initAllBinaryLayerCircularPool_2) this l_allbinaryLayerFactoryInterface l_total)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this HealLayerCircularStaticPool) l_sourceLayerInterface)
  (let (l_healLayer l_healthInterfaceCompositeInterface l_healthInterface)
    (cl-block jreturn
        (setf l_healLayer (jm_getNextInstance_0 this))
        (setf l_healthInterfaceCompositeInterface l_sourceLayerInterface)
        (setf l_healthInterface (jm_getHealthInterface_0 l_healthInterfaceCompositeInterface))
        (jm_visit_1 l_healLayer l_healthInterface))))
(JR.inheritStatics "HealLayerCircularStaticPool" "AllBinaryLayerCircularPool")


(JR.classPackage "HealLayerCircularStaticPool" "org.allbinary.game.ag.layer.pickup.health")

