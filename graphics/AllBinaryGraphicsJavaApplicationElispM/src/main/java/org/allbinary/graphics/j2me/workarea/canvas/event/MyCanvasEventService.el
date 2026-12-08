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
;;;; package org.allbinary.graphics.j2me.workarea.canvas.event

(defclass MyCanvasEventService (JObject)
  ())

(defvar MyCanvasEventService.jcell_listenerList :jnone)
(defun MyCanvasEventService.jstatic_listenerList ()
  (when (eq MyCanvasEventService.jcell_listenerList :jnone) (setq MyCanvasEventService.jcell_listenerList nil) (setq MyCanvasEventService.jcell_listenerList (EventListenerList.jnew_0)))
  MyCanvasEventService.jcell_listenerList)
(defun MyCanvasEventService.jset_listenerList (value) (setq MyCanvasEventService.jcell_listenerList value))
(gv-define-simple-setter MyCanvasEventService.jstatic_listenerList MyCanvasEventService.jset_listenerList)

(defvar MyCanvasEventService.jcell_DELETE :jnone)
(defun MyCanvasEventService.jstatic_DELETE ()
  (when (eq MyCanvasEventService.jcell_DELETE :jnone) (setq MyCanvasEventService.jcell_DELETE nil) (setq MyCanvasEventService.jcell_DELETE "delete"))
  MyCanvasEventService.jcell_DELETE)
(defun MyCanvasEventService.jset_DELETE (value) (setq MyCanvasEventService.jcell_DELETE value))
(gv-define-simple-setter MyCanvasEventService.jstatic_DELETE MyCanvasEventService.jset_DELETE)

(defvar MyCanvasEventService.jcell_DUPLICATE :jnone)
(defun MyCanvasEventService.jstatic_DUPLICATE ()
  (when (eq MyCanvasEventService.jcell_DUPLICATE :jnone) (setq MyCanvasEventService.jcell_DUPLICATE nil) (setq MyCanvasEventService.jcell_DUPLICATE "duplicate"))
  MyCanvasEventService.jcell_DUPLICATE)
(defun MyCanvasEventService.jset_DUPLICATE (value) (setq MyCanvasEventService.jcell_DUPLICATE value))
(gv-define-simple-setter MyCanvasEventService.jstatic_DUPLICATE MyCanvasEventService.jset_DUPLICATE)

(defvar MyCanvasEventService.jcell_SELECT :jnone)
(defun MyCanvasEventService.jstatic_SELECT ()
  (when (eq MyCanvasEventService.jcell_SELECT :jnone) (setq MyCanvasEventService.jcell_SELECT nil) (setq MyCanvasEventService.jcell_SELECT "select"))
  MyCanvasEventService.jcell_SELECT)
(defun MyCanvasEventService.jset_SELECT (value) (setq MyCanvasEventService.jcell_SELECT value))
(gv-define-simple-setter MyCanvasEventService.jstatic_SELECT MyCanvasEventService.jset_SELECT)

(defvar MyCanvasEventService.jcell_ROTATE :jnone)
(defun MyCanvasEventService.jstatic_ROTATE ()
  (when (eq MyCanvasEventService.jcell_ROTATE :jnone) (setq MyCanvasEventService.jcell_ROTATE nil) (setq MyCanvasEventService.jcell_ROTATE "rotate"))
  MyCanvasEventService.jcell_ROTATE)
(defun MyCanvasEventService.jset_ROTATE (value) (setq MyCanvasEventService.jcell_ROTATE value))
(gv-define-simple-setter MyCanvasEventService.jstatic_ROTATE MyCanvasEventService.jset_ROTATE)

(defvar MyCanvasEventService.jcell_EXPLODE :jnone)
(defun MyCanvasEventService.jstatic_EXPLODE ()
  (when (eq MyCanvasEventService.jcell_EXPLODE :jnone) (setq MyCanvasEventService.jcell_EXPLODE nil) (setq MyCanvasEventService.jcell_EXPLODE "explode"))
  MyCanvasEventService.jcell_EXPLODE)
(defun MyCanvasEventService.jset_EXPLODE (value) (setq MyCanvasEventService.jcell_EXPLODE value))
(gv-define-simple-setter MyCanvasEventService.jstatic_EXPLODE MyCanvasEventService.jset_EXPLODE)

(defvar MyCanvasEventService.jcell_AUTOEXPLODE :jnone)
(defun MyCanvasEventService.jstatic_AUTOEXPLODE ()
  (when (eq MyCanvasEventService.jcell_AUTOEXPLODE :jnone) (setq MyCanvasEventService.jcell_AUTOEXPLODE nil) (setq MyCanvasEventService.jcell_AUTOEXPLODE "autoExplode"))
  MyCanvasEventService.jcell_AUTOEXPLODE)
(defun MyCanvasEventService.jset_AUTOEXPLODE (value) (setq MyCanvasEventService.jcell_AUTOEXPLODE value))
(gv-define-simple-setter MyCanvasEventService.jstatic_AUTOEXPLODE MyCanvasEventService.jset_AUTOEXPLODE)

(defvar MyCanvasEventService.jcell_CENTER :jnone)
(defun MyCanvasEventService.jstatic_CENTER ()
  (when (eq MyCanvasEventService.jcell_CENTER :jnone) (setq MyCanvasEventService.jcell_CENTER nil) (setq MyCanvasEventService.jcell_CENTER "center"))
  MyCanvasEventService.jcell_CENTER)
(defun MyCanvasEventService.jset_CENTER (value) (setq MyCanvasEventService.jcell_CENTER value))
(gv-define-simple-setter MyCanvasEventService.jstatic_CENTER MyCanvasEventService.jset_CENTER)

    
(defun MyCanvasEventService.jnew_0 ()
  (let ((this (make-instance 'MyCanvasEventService)))
    (MyCanvasEventService.jinit_0 this)
    this))

(defun MyCanvasEventService.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun MyCanvasEventService.jm_addListener_1 (l_listener)
  (let ()
    (cl-block jreturn
        (jm_add_2 (MyCanvasEventService.jstatic_listenerList) (JR.className l_listener) l_listener))))

    
(defun MyCanvasEventService.jm_removeListener_1 (l_listener)
  (let ()
    (cl-block jreturn
        (jm_remove_2 (MyCanvasEventService.jstatic_listenerList) (JR.className l_listener) l_listener))))

    
(defun MyCanvasEventService.jm_fire_1 (l_evt)
  (let (l_listeners l_i)
    (cl-block jreturn
        (setf l_listeners (jm_getListenerList_0 (MyCanvasEventService.jstatic_listenerList)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_listeners))
                (cl-block jcontinue
            (if (eq (aref l_listeners l_i) (JR.className (aref l_listeners (JR.i32 (+ l_i 1)))))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_DELETE)) 0)
                    (progn
                    (jm_delete_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_DUPLICATE)) 0)
                    (progn
                    (jm_duplicate_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_SELECT)) 0)
                    (progn
                    (jm_select_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_ROTATE)) 0)
                    (progn
                    (jm_rotate_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_EXPLODE)) 0)
                    (progn
                    (jm_explode_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_AUTOEXPLODE)) 0)
                    (progn
                    (jm_autoExplode_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 l_evt) (MyCanvasEventService.jstatic_CENTER)) 0)
                    (progn
                    (jm_center_1 (aref l_listeners (JR.i32 (+ l_i 1))) l_evt))))))))))))
                (setf l_i (JR.i32 (+ l_i 2)))))))))


(JR.classPackage "MyCanvasEventService" "org.allbinary.graphics.j2me.workarea.canvas.event")

