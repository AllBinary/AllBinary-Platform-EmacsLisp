;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.configuration.feature

(defclass MultiPlayerGameFeatureFactory (JObject)
  ())

(defvar MultiPlayerGameFeatureFactory.jcell_instance :jnone)
(defun MultiPlayerGameFeatureFactory.jstatic_instance ()
  (when (eq MultiPlayerGameFeatureFactory.jcell_instance :jnone) (setq MultiPlayerGameFeatureFactory.jcell_instance nil) (setq MultiPlayerGameFeatureFactory.jcell_instance (MultiPlayerGameFeatureFactory.jnew_0)))
  MultiPlayerGameFeatureFactory.jcell_instance)
(defun MultiPlayerGameFeatureFactory.jset_instance (value) (setq MultiPlayerGameFeatureFactory.jcell_instance value))
(gv-define-simple-setter MultiPlayerGameFeatureFactory.jstatic_instance MultiPlayerGameFeatureFactory.jset_instance)

    
(defun MultiPlayerGameFeatureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MultiPlayerGameFeatureFactory.jstatic_instance)))))

    
(defun MultiPlayerGameFeatureFactory.jnew_0 ()
  (let ((this (make-instance 'MultiPlayerGameFeatureFactory)))
    (MultiPlayerGameFeatureFactory.jinit_0 this)
    this))

(defun MultiPlayerGameFeatureFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addCommands_1) (cl-defgeneric jm_addCommands_1 (this p1)))
(cl-defmethod jm_addCommands_1 ((this MultiPlayerGameFeatureFactory) l_anyType)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "MultiPlayerGameFeatureFactory" "org.allbinary.game.configuration.feature")

