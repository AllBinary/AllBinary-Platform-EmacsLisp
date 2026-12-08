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
;;;; package org.allbinary.game.combat.destroy.event

(defclass DestroyEventCircularStaticPool (JObject)
  ((f_EVENT_POOL :initform nil)))

(defvar DestroyEventCircularStaticPool.jcell_instance :jnone)
(defun DestroyEventCircularStaticPool.jstatic_instance ()
  (when (eq DestroyEventCircularStaticPool.jcell_instance :jnone) (setq DestroyEventCircularStaticPool.jcell_instance nil) (setq DestroyEventCircularStaticPool.jcell_instance (DestroyEventCircularStaticPool.jnew_0)))
  DestroyEventCircularStaticPool.jcell_instance)
(defun DestroyEventCircularStaticPool.jset_instance (value) (setq DestroyEventCircularStaticPool.jcell_instance value))
(gv-define-simple-setter DestroyEventCircularStaticPool.jstatic_instance DestroyEventCircularStaticPool.jset_instance)

    
(defun DestroyEventCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DestroyEventCircularStaticPool.jstatic_instance)))))

    
(defun DestroyEventCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'DestroyEventCircularStaticPool)))
    (DestroyEventCircularStaticPool.jinit_0 this)
    this))

(defun DestroyEventCircularStaticPool.jinit_0 (this)
    (setf (slot-value this 'f_EVENT_POOL) (AllBinaryEventCircularPool.jnew_1 20))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this DestroyEventCircularStaticPool) l_combatGameCanvas)
  (let ()
    (cl-block jreturn
        (jm_initAllBinaryEventCircularPool_1 (JR.lexicalField this 'f_EVENT_POOL) (DestroyEventFactory.jnew_1 l_combatGameCanvas)))))

    
(unless (fboundp 'jm_getInstanceForLayer_1) (cl-defgeneric jm_getInstanceForLayer_1 (this p1)))
(cl-defmethod jm_getInstanceForLayer_1 ((this DestroyEventCircularStaticPool) l_layerInterface)
  (let (l_destroyedEvent)
    (cl-block jreturn
        (setf l_destroyedEvent (jm_getNextInstance_0 (JR.lexicalField this 'f_EVENT_POOL)))
        (jm_setLayerInterfaceForCircularStaticPool_1 l_destroyedEvent l_layerInterface)
        (cl-return-from jreturn l_destroyedEvent))))


(JR.classPackage "DestroyEventCircularStaticPool" "org.allbinary.game.combat.destroy.event")

