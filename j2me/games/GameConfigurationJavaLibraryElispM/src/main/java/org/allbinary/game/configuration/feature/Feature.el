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
;;;; package org.allbinary.game.configuration.feature

(defclass Feature (JObject)
  ((f_name :initform nil)))

(defvar Feature.jcell_hashtable :jnone)
(defun Feature.jstatic_hashtable ()
  (when (eq Feature.jcell_hashtable :jnone) (setq Feature.jcell_hashtable nil) (setq Feature.jcell_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  Feature.jcell_hashtable)
(defun Feature.jset_hashtable (value) (setq Feature.jcell_hashtable value))
(gv-define-simple-setter Feature.jstatic_hashtable Feature.jset_hashtable)

    
(defun Feature.jnew_1 (l_name)
  (let ((this (make-instance 'Feature)))
    (Feature.jinit_1 this l_name)
    this))

(defun Feature.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (Feature.jm_add_2 l_name this)
        (jm_add_1 (ChangedGameFeatureListener.jm_getInstance_0) this)))
  this)

    
(defun Feature.jm_getInstance_1 (l_name)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (Feature.jstatic_hashtable) l_name)))))

    
(defun Feature.jm_add_2 (l_name l_gameFeature)
  (let ()
    (cl-block jreturn
        (jm_put_2 (Feature.jstatic_hashtable) l_name l_gameFeature))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Feature))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this Feature))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "Feature" "org.allbinary.game.configuration.feature")

