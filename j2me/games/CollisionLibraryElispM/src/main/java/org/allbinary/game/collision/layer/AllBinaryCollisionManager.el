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
;;;; package org.allbinary.game.collision.layer

(defclass AllBinaryCollisionManager (JObject)
  ())

(defvar AllBinaryCollisionManager.jcell_allBinaryCollisionManager :jnone)
(defun AllBinaryCollisionManager.jstatic_allBinaryCollisionManager ()
  (when (eq AllBinaryCollisionManager.jcell_allBinaryCollisionManager :jnone) (setq AllBinaryCollisionManager.jcell_allBinaryCollisionManager nil) (setq AllBinaryCollisionManager.jcell_allBinaryCollisionManager (AllBinaryCollisionManager.jnew_0)))
  AllBinaryCollisionManager.jcell_allBinaryCollisionManager)
(defun AllBinaryCollisionManager.jset_allBinaryCollisionManager (value) (setq AllBinaryCollisionManager.jcell_allBinaryCollisionManager value))
(gv-define-simple-setter AllBinaryCollisionManager.jstatic_allBinaryCollisionManager AllBinaryCollisionManager.jset_allBinaryCollisionManager)

    
(defun AllBinaryCollisionManager.jnew_0 ()
  (let ((this (make-instance 'AllBinaryCollisionManager)))
    (AllBinaryCollisionManager.jinit_0 this)
    this))

(defun AllBinaryCollisionManager.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AllBinaryCollisionManager.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryCollisionManager.jstatic_allBinaryCollisionManager)))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this AllBinaryCollisionManager) l_layerManager l_collidableInterfaceCompositeInterface l_startIndex)
  (let (l_size l_collidableInterfaceCompositeInterface2 l_index)
    (cl-block jreturn
        (setf l_size (jm_getSize_0 l_layerManager))
        (progn
            (setf l_index (JR.i32 (+ l_startIndex 1)))
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_collidableInterfaceCompositeInterface2 (jm_getLayerAt_1 l_layerManager l_index))
            (jm_collide_3 this l_layerManager l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_collide_3) (cl-defgeneric jm_collide_3 (this p1 p2 p3)))
(cl-defmethod jm_collide_3 ((this AllBinaryCollisionManager) l_layerManager l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2)
  (let (l_collidableBase2 l_collidableBase)
    (cl-block jreturn
        (setf l_collidableBase2 (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface2))
        (setf l_collidableBase (jm_getCollidableInferface_0 l_collidableInterfaceCompositeInterface))
        (if (jm_isCollidable_1 l_collidableBase2 l_collidableInterfaceCompositeInterface)
            (progn
            (if (jm_isCollisionInterface_2 l_collidableBase l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2)
                (progn
                (jm_collideInterface_2 l_collidableBase l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface2)
                (jm_collideInterface_2 l_collidableBase2 l_collidableInterfaceCompositeInterface l_collidableInterfaceCompositeInterface))))))))


(JR.classPackage "AllBinaryCollisionManager" "org.allbinary.game.collision.layer")

