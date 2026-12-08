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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass MouseStrings (JObject)
  ((f_MOUSE_PRESSED :initform nil)
   (f_MOUSE_RELEASED :initform nil)
   (f_MOUSE_CLICKED :initform nil)
   (f_MOUSE_DRAGGED :initform nil)
   (f_MOUSE_MOVED :initform nil)
   (f_MOUSE_PRESSED_LABEL :initform nil)
   (f_MOUSE_RELEASED_LABEL :initform nil)
   (f_MOUSE_CLICKED_LABEL :initform nil)
   (f_MOUSE_DRAGGED_LABEL :initform nil)
   (f_MOUSE_MOVED_LABEL :initform nil)))

(defvar MouseStrings.jcell_instance :jnone)
(defun MouseStrings.jstatic_instance ()
  (when (eq MouseStrings.jcell_instance :jnone) (setq MouseStrings.jcell_instance nil) (setq MouseStrings.jcell_instance (MouseStrings.jnew_0)))
  MouseStrings.jcell_instance)
(defun MouseStrings.jset_instance (value) (setq MouseStrings.jcell_instance value))
(gv-define-simple-setter MouseStrings.jstatic_instance MouseStrings.jset_instance)

(defun MouseStrings.jnew_0 ()
  (let ((this (make-instance 'MouseStrings)))
    (MouseStrings.jinit_0 this)
    this))

(defun MouseStrings.jinit_0 (this)
    (setf (slot-value this 'f_MOUSE_PRESSED) "mousePressed")
    (setf (slot-value this 'f_MOUSE_RELEASED) "mouseReleased")
    (setf (slot-value this 'f_MOUSE_CLICKED) "mouseClicked")
    (setf (slot-value this 'f_MOUSE_DRAGGED) "mouseDragged")
    (setf (slot-value this 'f_MOUSE_MOVED) "mouseMoved")
    (setf (slot-value this 'f_MOUSE_PRESSED_LABEL) (JR.concat "MousePressed" (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)))
    (setf (slot-value this 'f_MOUSE_RELEASED_LABEL) (JR.concat "MouseReleased" (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)))
    (setf (slot-value this 'f_MOUSE_CLICKED_LABEL) (JR.concat "MouseClicked" (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)))
    (setf (slot-value this 'f_MOUSE_DRAGGED_LABEL) (JR.concat "MouseDragged" (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)))
    (setf (slot-value this 'f_MOUSE_MOVED_LABEL) (JR.concat "MouseMoved" (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON_SEP)))
  this)

    
(defun MouseStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MouseStrings.jstatic_instance)))))


(JR.classPackage "MouseStrings" "org.allbinary.graphics.j2me.workarea.tools")

