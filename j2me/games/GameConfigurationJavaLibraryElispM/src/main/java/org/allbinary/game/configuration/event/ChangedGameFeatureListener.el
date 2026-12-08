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
;;;; package org.allbinary.game.configuration.event

(defclass ChangedGameFeatureListener (BaseChangedGameFeatureListener)
  ())

(defvar ChangedGameFeatureListener.jcell_gameFeatureListener :jnone)
(defun ChangedGameFeatureListener.jstatic_gameFeatureListener ()
  (when (eq ChangedGameFeatureListener.jcell_gameFeatureListener :jnone) (setq ChangedGameFeatureListener.jcell_gameFeatureListener nil) (setq ChangedGameFeatureListener.jcell_gameFeatureListener (ChangedGameFeatureListener.jnew_0)))
  ChangedGameFeatureListener.jcell_gameFeatureListener)
(defun ChangedGameFeatureListener.jset_gameFeatureListener (value) (setq ChangedGameFeatureListener.jcell_gameFeatureListener value))
(gv-define-simple-setter ChangedGameFeatureListener.jstatic_gameFeatureListener ChangedGameFeatureListener.jset_gameFeatureListener)

(defun ChangedGameFeatureListener.jnew_0 ()
  (let ((this (make-instance 'ChangedGameFeatureListener)))
    (ChangedGameFeatureListener.jinit_0 this)
    this))

(defun ChangedGameFeatureListener.jinit_0 (this)
  (JR.superInit "BaseChangedGameFeatureListener" 0 this)
  this)

    
(defun ChangedGameFeatureListener.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ChangedGameFeatureListener.jstatic_gameFeatureListener)))))

    
(unless (fboundp 'jm_isChangedGameConfiguration_1) (cl-defgeneric jm_isChangedGameConfiguration_1 (this p1)))
(cl-defmethod jm_isChangedGameConfiguration_1 ((this ChangedGameFeatureListener) l_gameConfiguration)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_list) l_gameConfiguration)))))
(JR.inheritStatics "ChangedGameFeatureListener" "BaseChangedGameFeatureListener")


(JR.classPackage "ChangedGameFeatureListener" "org.allbinary.game.configuration.event")

