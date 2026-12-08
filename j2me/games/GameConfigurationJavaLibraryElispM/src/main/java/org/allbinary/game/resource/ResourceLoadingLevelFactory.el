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
;;;; package org.allbinary.game.resource

(defclass ResourceLoadingLevelFactory (JObject)
  ((f_LOAD_EARLY :initform nil)
   (f_LOAD_TOUCH :initform nil)
   (f_LOAD_GAME :initform nil)
   (f_LEVEL :initform nil)
   (f_MAX_LEVEL :initform nil)
   (f_LOAD_ALL :initform nil)
   (f_RESOURCE_LOADING_LEVEL_ARRAY :initform nil)))

(defvar ResourceLoadingLevelFactory.jcell_instance :jnone)
(defun ResourceLoadingLevelFactory.jstatic_instance ()
  (when (eq ResourceLoadingLevelFactory.jcell_instance :jnone) (setq ResourceLoadingLevelFactory.jcell_instance nil) (setq ResourceLoadingLevelFactory.jcell_instance (ResourceLoadingLevelFactory.jnew_0)))
  ResourceLoadingLevelFactory.jcell_instance)
(defun ResourceLoadingLevelFactory.jset_instance (value) (setq ResourceLoadingLevelFactory.jcell_instance value))
(gv-define-simple-setter ResourceLoadingLevelFactory.jstatic_instance ResourceLoadingLevelFactory.jset_instance)

(defun ResourceLoadingLevelFactory.jnew_0 ()
  (let ((this (make-instance 'ResourceLoadingLevelFactory)))
    (ResourceLoadingLevelFactory.jinit_0 this)
    this))

(defun ResourceLoadingLevelFactory.jinit_0 (this)
    (setf (slot-value this 'f_LOAD_EARLY) (ResourceLoadingLevel.jnew_2 "Load Early" (Integer.jstatic_MAX_VALUE)))
    (setf (slot-value this 'f_LOAD_TOUCH) (ResourceLoadingLevel.jnew_2 "Load Touch" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 1))))
    (setf (slot-value this 'f_LOAD_GAME) (ResourceLoadingLevel.jnew_2 "Load Game" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 2))))
    (setf (slot-value this 'f_LEVEL) (ResourceLoadingLevel.jnew_2 "Level" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 99))))
    (setf (slot-value this 'f_MAX_LEVEL) (ResourceLoadingLevel.jnew_2 "Max Level" (JR.i32 (- (Integer.jstatic_MAX_VALUE) 100))))
    (setf (slot-value this 'f_LOAD_ALL) (ResourceLoadingLevel.jnew_2 "Load All" (JR.i32 (- 1))))
    (setf (slot-value this 'f_RESOURCE_LOADING_LEVEL_ARRAY) (vector (JR.lexicalField this 'f_LOAD_ALL) (JR.lexicalField this 'f_MAX_LEVEL) (JR.lexicalField this 'f_LEVEL) (JR.lexicalField this 'f_LOAD_GAME) (JR.lexicalField this 'f_LOAD_TOUCH) (JR.lexicalField this 'f_LOAD_EARLY)))
  this)

    
(defun ResourceLoadingLevelFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ResourceLoadingLevelFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getLevelString_1) (cl-defgeneric jm_getLevelString_1 (this p1)))
(cl-defmethod jm_getLevelString_1 ((this ResourceLoadingLevelFactory) l_level)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_RESOURCE_LOADING_LEVEL_ARRAY)))
                (cl-block jcontinue
            (if (= l_level (jm_getLevel_0 (aref (JR.lexicalField this 'f_RESOURCE_LOADING_LEVEL_ARRAY) l_index)))
                (progn
                (cl-return-from jreturn (jm_getName_0 (aref (JR.lexicalField this 'f_RESOURCE_LOADING_LEVEL_ARRAY) l_index))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (JR.str l_level)))))


(JR.classPackage "ResourceLoadingLevelFactory" "org.allbinary.game.resource")

