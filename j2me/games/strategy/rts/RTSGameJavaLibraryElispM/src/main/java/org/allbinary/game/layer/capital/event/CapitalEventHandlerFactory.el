;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.capital.event

(defclass CapitalEventHandlerFactory (JObject)
  ())

(defvar CapitalEventHandlerFactory.jclinit_state nil)
(defun CapitalEventHandlerFactory.jclinit ()
  (unless CapitalEventHandlerFactory.jclinit_state
    (setf CapitalEventHandlerFactory.jclinit_state t)
    (CapitalEventHandlerFactory.jinitializer))
  nil)

(defvar CapitalEventHandlerFactory.jcell_capitalEventHandlerArray :jnone)
(defun CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray ()
  (CapitalEventHandlerFactory.jclinit)
  (when (eq CapitalEventHandlerFactory.jcell_capitalEventHandlerArray :jnone) (setq CapitalEventHandlerFactory.jcell_capitalEventHandlerArray nil) (setq CapitalEventHandlerFactory.jcell_capitalEventHandlerArray (JR.newArray nil 10)))
  CapitalEventHandlerFactory.jcell_capitalEventHandlerArray)
(defun CapitalEventHandlerFactory.jset_capitalEventHandlerArray (value)
  (CapitalEventHandlerFactory.jclinit) (setq CapitalEventHandlerFactory.jcell_capitalEventHandlerArray value))
(gv-define-simple-setter CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray CapitalEventHandlerFactory.jset_capitalEventHandlerArray)

(defun CapitalEventHandlerFactory.jnew_0 ()
  (CapitalEventHandlerFactory.jclinit)
  (let ((this (make-instance 'CapitalEventHandlerFactory)))
    (CapitalEventHandlerFactory.jinit_0 this)
    this))

(defun CapitalEventHandlerFactory.jinit_0 (this)
  this)

    
(defun CapitalEventHandlerFactory.jinitializer ()
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) l_index) (CapitalEventHandler.jnew_0)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(defun CapitalEventHandlerFactory.jm_getInstance_1 (l_groupInterface)
  (let (l_groupId)
    (cl-block jreturn
        (setf l_groupId (JR.i32 (jm_getGroupId_0 l_groupInterface)))
        (cl-return-from jreturn (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) l_groupId)))))

    
(defun CapitalEventHandlerFactory.jm_removeAll_0 ()
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))


(JR.classPackage "CapitalEventHandlerFactory" "org.allbinary.game.layer.capital.event")

