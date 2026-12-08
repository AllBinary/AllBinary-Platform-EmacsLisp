;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.drop

(defclass PlacedLayerFactory (JObject)
  ((f_list :initform nil)
   (f_basicArrayListUtil :initform nil)))

(defvar PlacedLayerFactory.jcell_instance :jnone)
(defun PlacedLayerFactory.jstatic_instance ()
  (when (eq PlacedLayerFactory.jcell_instance :jnone) (setq PlacedLayerFactory.jcell_instance nil) (setq PlacedLayerFactory.jcell_instance (PlacedLayerFactory.jnew_0)))
  PlacedLayerFactory.jcell_instance)
(defun PlacedLayerFactory.jset_instance (value) (setq PlacedLayerFactory.jcell_instance value))
(gv-define-simple-setter PlacedLayerFactory.jstatic_instance PlacedLayerFactory.jset_instance)

    
(defun PlacedLayerFactory.jnew_0 ()
  (let ((this (make-instance 'PlacedLayerFactory)))
    (PlacedLayerFactory.jinit_0 this)
    this))

(defun PlacedLayerFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this PlacedLayerFactory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(defun PlacedLayerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlacedLayerFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this PlacedLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_getRandomInstance_0) (cl-defgeneric jm_getRandomInstance_0 (this)))
(cl-defmethod jm_getRandomInstance_0 ((this PlacedLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRandom_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PlacedLayerFactory) l_layerInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterfaceFactoryInterface))))


(JR.classPackage "PlacedLayerFactory" "org.allbinary.game.layer.drop")

