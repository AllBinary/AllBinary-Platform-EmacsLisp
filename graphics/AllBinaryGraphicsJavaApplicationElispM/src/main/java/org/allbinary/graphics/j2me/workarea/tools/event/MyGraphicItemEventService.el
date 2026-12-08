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
;;;; package org.allbinary.graphics.j2me.workarea.tools.event

(defclass MyGraphicItemEventService (JObject)
  ())

(defvar MyGraphicItemEventService.jcell_listenerList :jnone)
(defun MyGraphicItemEventService.jstatic_listenerList ()
  (when (eq MyGraphicItemEventService.jcell_listenerList :jnone) (setq MyGraphicItemEventService.jcell_listenerList nil) (setq MyGraphicItemEventService.jcell_listenerList (EventListenerList.jnew_0)))
  MyGraphicItemEventService.jcell_listenerList)
(defun MyGraphicItemEventService.jset_listenerList (value) (setq MyGraphicItemEventService.jcell_listenerList value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_listenerList MyGraphicItemEventService.jset_listenerList)

(defvar MyGraphicItemEventService.jcell_DELETE :jnone)
(defun MyGraphicItemEventService.jstatic_DELETE ()
  (when (eq MyGraphicItemEventService.jcell_DELETE :jnone) (setq MyGraphicItemEventService.jcell_DELETE nil) (setq MyGraphicItemEventService.jcell_DELETE "delete"))
  MyGraphicItemEventService.jcell_DELETE)
(defun MyGraphicItemEventService.jset_DELETE (value) (setq MyGraphicItemEventService.jcell_DELETE value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_DELETE MyGraphicItemEventService.jset_DELETE)

(defvar MyGraphicItemEventService.jcell_DESELECT :jnone)
(defun MyGraphicItemEventService.jstatic_DESELECT ()
  (when (eq MyGraphicItemEventService.jcell_DESELECT :jnone) (setq MyGraphicItemEventService.jcell_DESELECT nil) (setq MyGraphicItemEventService.jcell_DESELECT "deselect"))
  MyGraphicItemEventService.jcell_DESELECT)
(defun MyGraphicItemEventService.jset_DESELECT (value) (setq MyGraphicItemEventService.jcell_DESELECT value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_DESELECT MyGraphicItemEventService.jset_DESELECT)

(defvar MyGraphicItemEventService.jcell_SELECT :jnone)
(defun MyGraphicItemEventService.jstatic_SELECT ()
  (when (eq MyGraphicItemEventService.jcell_SELECT :jnone) (setq MyGraphicItemEventService.jcell_SELECT nil) (setq MyGraphicItemEventService.jcell_SELECT "select"))
  MyGraphicItemEventService.jcell_SELECT)
(defun MyGraphicItemEventService.jset_SELECT (value) (setq MyGraphicItemEventService.jcell_SELECT value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_SELECT MyGraphicItemEventService.jset_SELECT)

(defvar MyGraphicItemEventService.jcell_DUPLICATE :jnone)
(defun MyGraphicItemEventService.jstatic_DUPLICATE ()
  (when (eq MyGraphicItemEventService.jcell_DUPLICATE :jnone) (setq MyGraphicItemEventService.jcell_DUPLICATE nil) (setq MyGraphicItemEventService.jcell_DUPLICATE "duplicate"))
  MyGraphicItemEventService.jcell_DUPLICATE)
(defun MyGraphicItemEventService.jset_DUPLICATE (value) (setq MyGraphicItemEventService.jcell_DUPLICATE value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_DUPLICATE MyGraphicItemEventService.jset_DUPLICATE)

(defvar MyGraphicItemEventService.jcell_ROTATE :jnone)
(defun MyGraphicItemEventService.jstatic_ROTATE ()
  (when (eq MyGraphicItemEventService.jcell_ROTATE :jnone) (setq MyGraphicItemEventService.jcell_ROTATE nil) (setq MyGraphicItemEventService.jcell_ROTATE "rotate"))
  MyGraphicItemEventService.jcell_ROTATE)
(defun MyGraphicItemEventService.jset_ROTATE (value) (setq MyGraphicItemEventService.jcell_ROTATE value))
(gv-define-simple-setter MyGraphicItemEventService.jstatic_ROTATE MyGraphicItemEventService.jset_ROTATE)

    
(defun MyGraphicItemEventService.jnew_0 ()
  (let ((this (make-instance 'MyGraphicItemEventService)))
    (MyGraphicItemEventService.jinit_0 this)
    this))

(defun MyGraphicItemEventService.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun MyGraphicItemEventService.jm_addListener_1 (l_listener)
  (let ()
    (cl-block jreturn
        (jm_add_2 (MyGraphicItemEventService.jstatic_listenerList) (JR.className l_listener) l_listener))))

    
(defun MyGraphicItemEventService.jm_removeListener_1 (l_listener)
  (let ()
    (cl-block jreturn
        (jm_remove_2 (MyGraphicItemEventService.jstatic_listenerList) (JR.className l_listener) l_listener))))

    
(defun MyGraphicItemEventService.jm_fire_1 (l_evt)
  (let (l_listeners l_i)
    (cl-block jreturn
        (setf l_listeners (jm_getListenerList_0 (MyGraphicItemEventService.jstatic_listenerList)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_listeners))
                (cl-block jcontinue
            (if (eq (aref l_listeners l_i) (JR.className (aref l_listeners (JR.i32 (+ l_i 1)))))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyGraphicItemEventService.jstatic_SELECT)) 0)
                    (progn
                    (jm_highlight_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyGraphicItemEventService.jstatic_DESELECT)) 0)
                    (progn
                    (jm_deselect_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyGraphicItemEventService.jstatic_DELETE)) 0)
                    (progn
                    (jm_delete_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyGraphicItemEventService.jstatic_DUPLICATE)) 0)
                    (progn
                    (jm_duplicate_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyGraphicItemEventService.jstatic_ROTATE)) 0)
                    (progn
                    (jm_rotate_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))))))))))
                (setf l_i (JR.i32 (+ l_i 2)))))))))


(JR.classPackage "MyGraphicItemEventService" "org.allbinary.graphics.j2me.workarea.tools.event")

