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
;;;; package org.allbinary.graphics.j2me.workarea

(defclass WorkAreaJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_canvasJPanelList :initform nil)
   (f_canvasHolderJPanel :initform nil)
   (f_name :initform nil)
   (f_selectedFrame :initform 0)
   (f_propertiesJPanel :initform nil)
   (f_workAreaJTreeJPanel :initform nil)
   (f_isPlaying :initform nil)
   (f_innerJPanel :initform nil)))

(JR.registerInterfaces (quote WorkAreaJPanel) (quote (WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable )))

(defvar WorkAreaJPanel.jcell_document :jnone)
(defun WorkAreaJPanel.jstatic_document ()
  (when (eq WorkAreaJPanel.jcell_document :jnone) (setq WorkAreaJPanel.jcell_document nil) (setq WorkAreaJPanel.jcell_document nil))
  WorkAreaJPanel.jcell_document)
(defun WorkAreaJPanel.jset_document (value) (setq WorkAreaJPanel.jcell_document value))
(gv-define-simple-setter WorkAreaJPanel.jstatic_document WorkAreaJPanel.jset_document)

    
(defun WorkAreaJPanel.jnew_4 (l_name l_dimension l_x l_y)
  (let ((this (make-instance 'WorkAreaJPanel)))
    (WorkAreaJPanel.jinit_4 this l_name l_dimension l_x l_y)
    this))

(defun WorkAreaJPanel.jinit_4 (this l_name l_dimension l_x l_y)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (setf (slot-value this 'f_isPlaying) nil)
    
  (let (l_canvasJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_initComponents_0 this)
            (setf (JR.lexicalField this 'f_name) l_name)
            (jm_initMyComponents_1 this l_dimension)
            (setf (JR.lexicalField this 'f_workAreaJTreeJPanel) (WorkAreaJTreeJPanel.jnew_1 (JR.lexicalField this 'f_name)))
            (setf l_canvasJPanel (CanvasJPanel.jnew_4 (JR.lexicalField this 'f_workAreaJTreeJPanel) (jm_getSize_0 this) l_x l_y))
            (jm_add_1 (JR.lexicalField this 'f_canvasJPanelList) l_canvasJPanel)
            (setf (JR.lexicalField this 'f_selectedFrame) 0)
            (jm_set_1 (JR.lexicalField this 'f_propertiesJPanel) (JR.lexicalField this 'f_workAreaJTreeJPanel))
            (jm_add_1 (JR.lexicalField this 'f_canvasHolderJPanel) l_canvasJPanel)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun WorkAreaJPanel.jnew_2 (l_workAreaDom l_dimension)
  (let ((this (make-instance 'WorkAreaJPanel)))
    (WorkAreaJPanel.jinit_2 this l_workAreaDom l_dimension)
    this))

(defun WorkAreaJPanel.jinit_2 (this l_workAreaDom l_dimension)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (setf (slot-value this 'f_isPlaying) nil)
    
  (let (l_canvasNodeList l_numberOfFrames l_node l_canvasJPanel l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_initComponents_0 this)
            (setf (JR.lexicalField this 'f_name) (jm_getName_0 l_workAreaDom))
            (jm_initMyComponents_1 this l_dimension)
            (setf l_canvasNodeList (jm_getCanvasNodes_0 l_workAreaDom))
            (setf l_numberOfFrames (jm_size_0 l_canvasNodeList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_numberOfFrames)
                    (cl-block jcontinue
                (setf l_node (jm_get_1 l_canvasNodeList l_index))
                (setf l_canvasJPanel (CanvasJPanel.jnew_3 (JR.lexicalField this 'f_workAreaJTreeJPanel) (jm_getSize_0 this) (CanvasDom.jnew_1 l_node)))
                (jm_add_1 (JR.lexicalField this 'f_canvasJPanelList) l_canvasJPanel))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf (JR.lexicalField this 'f_selectedFrame) 0)
            (jm_add_1 (JR.lexicalField this 'f_canvasHolderJPanel) (jm_getCurrentFrame_0 this))
            (jm_set_1 (JR.lexicalField this 'f_propertiesJPanel) (JR.lexicalField this 'f_workAreaJTreeJPanel))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (LOGGING.jm_contains_1 (LOGGING.jstatic_LOADINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Constructor Error" this "WorkAreaJPanel" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_initMyComponents_1) (cl-defgeneric jm_initMyComponents_1 (this p1)))
(cl-defmethod jm_initMyComponents_1 ((this WorkAreaJPanel) l_dimension)
  (let (l_gridBagLayout l_gridBagConstraints l_toolJPanel)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workAreaJTreeJPanel) (WorkAreaJTreeJPanel.jnew_1 (JR.lexicalField this 'f_name)))
        (setf (JR.lexicalField this 'f_canvasHolderJPanel) (JPanel.jnew_0))
        (jm_setSize_1 (JR.lexicalField this 'f_canvasHolderJPanel) l_dimension)
        (jm_setLayout_1 (JR.lexicalField this 'f_canvasHolderJPanel) (GridLayout.jnew_2 1 1))
        (jm_setSize_1 this l_dimension)
        (setf (JR.lexicalField this 'f_canvasJPanelList) (LinkedList.jnew_0))
        (setf l_gridBagLayout (GridBagLayout.jnew_0))
        (setf l_gridBagConstraints (GridBagConstraints.jnew_0))
        (jm_setLayout_1 (JR.lexicalField this 'f_innerJPanel) l_gridBagLayout)
        (setf (slot-value l_gridBagConstraints 'f_gridx) 0)
        (setf (slot-value l_gridBagConstraints 'f_gridy) 0)
        (setf (slot-value l_gridBagConstraints 'f_gridwidth) 1)
        (setf (slot-value l_gridBagConstraints 'f_fill) (GridBagConstraints.jstatic_BOTH))
        (setf (slot-value l_gridBagConstraints 'f_weightx) 0.05)
        (setf (slot-value l_gridBagConstraints 'f_weighty) 0.05)
        (setf l_toolJPanel (ToolJPanel.jnew_0))
        (jm_setConstraints_2 l_gridBagLayout l_toolJPanel l_gridBagConstraints)
        (jm_add_1 (JR.lexicalField this 'f_innerJPanel) l_toolJPanel)
        (setf l_gridBagConstraints (GridBagConstraints.jnew_0))
        (setf (slot-value l_gridBagConstraints 'f_gridx) 1)
        (setf (slot-value l_gridBagConstraints 'f_gridy) 0)
        (setf (slot-value l_gridBagConstraints 'f_gridwidth) 6)
        (setf (slot-value l_gridBagConstraints 'f_fill) (GridBagConstraints.jstatic_BOTH))
        (setf (slot-value l_gridBagConstraints 'f_weightx) 1)
        (setf (slot-value l_gridBagConstraints 'f_weighty) 1)
        (jm_setConstraints_2 l_gridBagLayout (JR.lexicalField this 'f_canvasHolderJPanel) l_gridBagConstraints)
        (jm_add_1 (JR.lexicalField this 'f_innerJPanel) (JR.lexicalField this 'f_canvasHolderJPanel))
        (setf l_gridBagConstraints (GridBagConstraints.jnew_0))
        (setf (slot-value l_gridBagConstraints 'f_gridx) 8)
        (setf (slot-value l_gridBagConstraints 'f_gridy) 0)
        (setf (slot-value l_gridBagConstraints 'f_gridwidth) (GridBagConstraints.jstatic_REMAINDER))
        (setf (slot-value l_gridBagConstraints 'f_fill) (GridBagConstraints.jstatic_BOTH))
        (setf (slot-value l_gridBagConstraints 'f_weightx) 0.1)
        (setf (slot-value l_gridBagConstraints 'f_weighty) 0.1)
        (setf (JR.lexicalField this 'f_propertiesJPanel) (PropertiesJPanel.jnew_0))
        (jm_setConstraints_2 l_gridBagLayout (JR.lexicalField this 'f_propertiesJPanel) l_gridBagConstraints)
        (jm_add_1 (JR.lexicalField this 'f_innerJPanel) (JR.lexicalField this 'f_propertiesJPanel))
        (MyCanvasEventService.jm_addListener_1 this))))

    
(unless (fboundp 'jm_getCanvasHashMap_0) (cl-defgeneric jm_getCanvasHashMap_0 (this)))
(cl-defmethod jm_getCanvasHashMap_0 ((this WorkAreaJPanel))
  (let (l_canvasJPanelHashMap l_size l_canvasJPanel l_index)
    (cl-block jreturn
        (setf l_canvasJPanelHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) l_index))
            (jm_put_2 l_canvasJPanelHashMap (jm_getTreeNode_0 l_canvasJPanel) l_index))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_canvasJPanelHashMap))))

    
(unless (fboundp 'jm_play_0) (cl-defgeneric jm_play_0 (this)))
(cl-defmethod jm_play_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isPlaying) t))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isPlaying) nil))))

    
(unless (fboundp 'jm_isPlaying_0) (cl-defgeneric jm_isPlaying_0 (this)))
(cl-defmethod jm_isPlaying_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isPlaying)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this WorkAreaJPanel) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_disableCanvas_0) (cl-defgeneric jm_disableCanvas_0 (this)))
(cl-defmethod jm_disableCanvas_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (jm_removeAll_0 (JR.lexicalField this 'f_canvasHolderJPanel)))))

    
(unless (fboundp 'jm_enableCanvas_0) (cl-defgeneric jm_enableCanvas_0 (this)))
(cl-defmethod jm_enableCanvas_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_canvasHolderJPanel) (jm_getCurrentFrame_0 this)))))

    
(unless (fboundp 'jm_deselect_0) (cl-defgeneric jm_deselect_0 (this)))
(cl-defmethod jm_deselect_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote JPanel) (function jm_setVisible_1) this nil))))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this WorkAreaJPanel))
  (let (l_component)
    (cl-block jreturn
        (JR.superCall (quote JPanel) (function jm_setVisible_1) this t)
        (if (eq (jm_getComponentCount_0 (JR.lexicalField this 'f_canvasHolderJPanel)) 1)
            (progn
            (setf l_component (jm_getComponent_1 (JR.lexicalField this 'f_canvasHolderJPanel) 0))
            (if (not (null l_component))
                (progn
                (jm_repaint_0 l_component))))))))

    
(unless (fboundp 'jm_changeZoom_1) (cl-defgeneric jm_changeZoom_1 (this p1)))
(cl-defmethod jm_changeZoom_1 ((this WorkAreaJPanel) l_factor)
  (let (l_size l_canvasJPanel l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) l_index))
            (jm_setZoom_1 (jm_getGrid_0 l_canvasJPanel) (JR.i32 (+ (jm_getZoom_0 (jm_getGrid_0 l_canvasJPanel)) l_factor))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getCurrentFrame_0) (cl-defgeneric jm_getCurrentFrame_0 (this)))
(cl-defmethod jm_getCurrentFrame_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) (JR.lexicalField this 'f_selectedFrame))))))

    
(unless (fboundp 'jm_initDuplicate_1) (cl-defgeneric jm_initDuplicate_1 (this p1)))
(cl-defmethod jm_initDuplicate_1 ((this WorkAreaJPanel) l_newCanvasJPanel)
  (let ()
    (cl-block jreturn
        (if (not (null l_newCanvasJPanel))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_canvasJPanelList) l_newCanvasJPanel)
            (jm_select_1 this (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)) 1))))))))

    
(JR.defmethod jm_duplicate_1 ((this WorkAreaJPanel) l_treeNode)
  (JR.overload (list
    (list (lambda ( l_treeNode) 
  (let (l_canvasJPanelHashMap l_frameInteger l_canvasJPanel)
    (cl-block jreturn
        (setf l_canvasJPanelHashMap (jm_getCanvasHashMap_0 this))
        (if (jm_containsKey_1 l_canvasJPanelHashMap l_treeNode)
            (progn
            (setf l_frameInteger (jm_get_1 l_canvasJPanelHashMap l_treeNode))
            (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) (jm_intValue_0 l_frameInteger)))
            (jm_initDuplicate_1 this (jm_duplicate_0 l_canvasJPanel))))))) (list "L:MutableTreeNode"))
    (list (lambda ( l_evt) 
  (let ()
    (cl-block jreturn
        (jm_duplicate_1 this (jm_getTreeNode_0 l_evt))))) (list "L:MyCanvasEvent"))) l_treeNode))

    
(unless (fboundp 'jm_autoRotate_2) (cl-defgeneric jm_autoRotate_2 (this p1 p2)))
(cl-defmethod jm_autoRotate_2 ((this WorkAreaJPanel) l_increments l_totalAngle)
  (let (l_incrementAngle l_canvasJPanel l_newCanvasJPanel l_index)
    (cl-block jreturn
        (setf l_incrementAngle (JR.idiv l_totalAngle l_increments))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_increments)
                (cl-block jcontinue
            (setf l_canvasJPanel (jm_getCurrentFrame_0 this))
            (setf l_newCanvasJPanel (jm_duplicate_0 l_canvasJPanel))
            (jm_setAngle_1 l_newCanvasJPanel (JR.i32 (* l_incrementAngle l_index)))
            (jm_initDuplicate_1 this l_newCanvasJPanel))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_explodeAll_0) (cl-defgeneric jm_explodeAll_0 (this)))
(cl-defmethod jm_explodeAll_0 ((this WorkAreaJPanel))
  (let (l_canvasJPanel)
    (cl-block jreturn
        (setf l_canvasJPanel (jm_getCurrentFrame_0 this))
        (jm_explodeAll_0 l_canvasJPanel))))

    
(unless (fboundp 'jm_autoExplode_2) (cl-defgeneric jm_autoExplode_2 (this p1 p2)))
(cl-defmethod jm_autoExplode_2 ((this WorkAreaJPanel) l_numberOfFrames l_explodeType)
  (let (l_canvasJPanel l_newCanvasJPanel l_index)
    (cl-block jreturn
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_numberOfFrames)
                (cl-block jcontinue
            (setf l_canvasJPanel (jm_getCurrentFrame_0 this))
            (setf l_newCanvasJPanel (jm_duplicate_0 l_canvasJPanel))
            (jm_explode_2 l_newCanvasJPanel (JR.i32 (+ l_index 1)) l_explodeType)
            (jm_initDuplicate_1 this l_newCanvasJPanel))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_autoMirror_0) (cl-defgeneric jm_autoMirror_0 (this)))
(cl-defmethod jm_autoMirror_0 ((this WorkAreaJPanel))
  (let (l_canvasJPanel l_newCanvasJPanel)
    (cl-block jreturn
        (setf l_canvasJPanel (jm_getCurrentFrame_0 this))
        (setf l_newCanvasJPanel (jm_duplicate_0 l_canvasJPanel))
        (jm_mirror_0 l_newCanvasJPanel)
        (jm_initDuplicate_1 this l_newCanvasJPanel))))

    
(JR.defmethod jm_select_1 ((this WorkAreaJPanel) l_index)
  (JR.overload (list
    (list (lambda ( l_index) 
  (let (l_canvasJPanel)
    (cl-block jreturn
        (if (< l_index (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)))
            (progn
            (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) l_index))
            (if (not (null l_canvasJPanel))
                (progn
                (jm_removeAll_0 (JR.lexicalField this 'f_canvasHolderJPanel))
                (jm_add_1 (JR.lexicalField this 'f_canvasHolderJPanel) l_canvasJPanel)
                (setf (JR.lexicalField this 'f_selectedFrame) l_index)
                (jm_changed_0 l_canvasJPanel)
                (jm_repaint_0 (JR.lexicalField this 'f_canvasHolderJPanel))
                (jm_repaint_0 l_canvasJPanel)))))))) (list "I"))
    (list (lambda ( l_treeNode) 
  (let (l_canvasJPanelHashMap l_frameInteger)
    (cl-block jreturn
        (setf l_canvasJPanelHashMap (jm_getCanvasHashMap_0 this))
        (setf l_frameInteger (jm_get_1 l_canvasJPanelHashMap l_treeNode))
        (if (not (null l_frameInteger))
            (progn
            (jm_select_1 this (jm_intValue_0 l_frameInteger))))))) (list "L:MutableTreeNode"))
    (list (lambda ( l_evt) 
  (let ()
    (cl-block jreturn
        (jm_select_1 this (jm_getTreeNode_0 l_evt))
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Frame Selected")))) (list "L:MyCanvasEvent"))) l_index))

    
    
(defun WorkAreaJPanel.jm_getDocument_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WorkAreaJPanel.jstatic_document)))))

    
(unless (fboundp 'jm_toDocument_0) (cl-defgeneric jm_toDocument_0 (this)))
(cl-defmethod jm_toDocument_0 ((this WorkAreaJPanel))
  (let (l_workAreaNode l_nameNode l_nameTextNode l_framesNode l_size l_canvasJPanel l_index)
    (cl-block jreturn
        (setf (WorkAreaJPanel.jstatic_document) (jm_createDocument_0 (DomHelper.jm_getInstance_0)))
        (setf l_workAreaNode (jm_createElement_1 (WorkAreaJPanel.jstatic_document) (WorkAreaDom.jstatic_WORKAREA)))
        (setf l_nameNode (jm_createElement_1 (WorkAreaJPanel.jstatic_document) (WorkAreaDom.jstatic_NAME)))
        (setf l_nameTextNode (jm_createTextNode_1 (WorkAreaJPanel.jstatic_document) (JR.lexicalField this 'f_name)))
        (jm_appendChild_1 l_nameNode l_nameTextNode)
        (setf l_framesNode (jm_createElement_1 (WorkAreaJPanel.jstatic_document) (WorkAreaDom.jstatic_FRAMES)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) l_index))
            (jm_appendChild_1 l_framesNode (jm_toDom_0 l_canvasJPanel)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_appendChild_1 l_workAreaNode l_nameNode)
        (jm_appendChild_1 l_workAreaNode l_framesNode)
        (jm_appendChild_1 (WorkAreaJPanel.jstatic_document) l_workAreaNode)
        (cl-return-from jreturn (WorkAreaJPanel.jstatic_document)))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this WorkAreaJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_innerJPanel) (JPanel.jnew_0))
        (jm_setLayout_1 this (GridLayout.jnew_2 1 1))
        (jm_addKeyListener_1 (JR.lexicalField this 'f_innerJPanel) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_innerJPanelKeyTyped_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_innerJPanelKeyPressed_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_innerJPanelKeyReleased_1 this l_evt)))))) (JR.superInit "KeyAdapter" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_innerJPanel)))))

    
(unless (fboundp 'jm_innerJPanelKeyReleased_1) (cl-defgeneric jm_innerJPanelKeyReleased_1 (this p1)))
(cl-defmethod jm_innerJPanelKeyReleased_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Key Pressed1"))))

    
(unless (fboundp 'jm_innerJPanelKeyPressed_1) (cl-defgeneric jm_innerJPanelKeyPressed_1 (this p1)))
(cl-defmethod jm_innerJPanelKeyPressed_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Key Pressed2"))))

    
(unless (fboundp 'jm_innerJPanelKeyTyped_1) (cl-defgeneric jm_innerJPanelKeyTyped_1 (this p1)))
(cl-defmethod jm_innerJPanelKeyTyped_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Key Pressed3"))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this WorkAreaJPanel) l_keyEvent)
  (let ()
    (cl-block jreturn
        (jm_keyPressed_1 (jm_getCurrentFrame_0 this) l_keyEvent))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this WorkAreaJPanel) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyTyped_1) (cl-defgeneric jm_keyTyped_1 (this p1)))
(cl-defmethod jm_keyTyped_1 ((this WorkAreaJPanel) l_keyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this WorkAreaJPanel) l_evt)
  (let (l_canvasJPanelHashMap l_frameInt)
    (cl-block jreturn
        (setf l_canvasJPanelHashMap (jm_getCanvasHashMap_0 this))
        (if (jm_containsKey_1 l_canvasJPanelHashMap (jm_getTreeNode_0 l_evt))
            (progn
            (jm_removeAll_0 (JR.lexicalField this 'f_canvasHolderJPanel))
            (setf l_frameInt (jm_get_1 l_canvasJPanelHashMap (jm_getTreeNode_0 l_evt)))
            (jm_remove_1 (JR.lexicalField this 'f_canvasJPanelList) (jm_intValue_0 l_frameInt))
            (jm_select_1 this (jm_intValue_0 l_frameInt)))))))

    
    
    
(unless (fboundp 'jm_rotate_1) (cl-defgeneric jm_rotate_1 (this p1)))
(cl-defmethod jm_rotate_1 ((this WorkAreaJPanel) l_evt)
  (let (l_canvasJPanelHashMap l_treeNode l_frameInt l_canvasJPanel)
    (cl-block jreturn
        (setf l_canvasJPanelHashMap (jm_getCanvasHashMap_0 this))
        (setf l_treeNode (jm_getTreeNode_0 l_evt))
        (setf l_frameInt (jm_get_1 l_canvasJPanelHashMap (jm_getTreeNode_0 l_evt)))
        (setf l_canvasJPanel (jm_get_1 (JR.lexicalField this 'f_canvasJPanelList) (jm_intValue_0 l_frameInt)))
        (if (not (null l_canvasJPanel))
            (progn
            (jm_addAngle_1 l_canvasJPanel (jm_getAngle_0 l_evt))
            (jm_select_1 this (jm_intValue_0 l_frameInt))))
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) "Canvas Rotated"))))

    
(unless (fboundp 'jm_explode_1) (cl-defgeneric jm_explode_1 (this p1)))
(cl-defmethod jm_explode_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_explodeAll_0 this))))

    
(unless (fboundp 'jm_autoExplode_1) (cl-defgeneric jm_autoExplode_1 (this p1)))
(cl-defmethod jm_autoExplode_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_autoExplode_2 this 10 0))))

    
(unless (fboundp 'jm_center_0) (cl-defgeneric jm_center_0 (this)))
(cl-defmethod jm_center_0 ((this WorkAreaJPanel))
  (let (l_canvasJPanel)
    (cl-block jreturn
        (setf l_canvasJPanel (jm_getCurrentFrame_0 this))
        (jm_center_0 l_canvasJPanel))))

    
(unless (fboundp 'jm_center_1) (cl-defgeneric jm_center_1 (this p1)))
(cl-defmethod jm_center_1 ((this WorkAreaJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_center_0 this))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this WorkAreaJPanel))
  (let (l_size l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-block jbreak (while t
                    (cl-block jcontinue
                (if (jm_isPlaying_0 this)
                    (progn
                    (setf l_size (jm_size_0 (JR.lexicalField this 'f_canvasJPanelList)))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (if (not (jm_isPlaying_0 this))
                            (progn
                            (cl-return-from jbreak)))
                        (jm_select_1 this l_index)
                        (Thread.jm_sleep_1 100))
                            (setf l_index (JR.i32 (+ l_index 1)))))))
                    (progn
                    (Thread.jm_sleep_1 500)))
                (Thread.jm_sleep_1 250))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "WorkAreaJPanel" "JPanel")
(JR.inheritStatics "WorkAreaJPanel" "WorkAreaJPanelInterface")
(JR.inheritStatics "WorkAreaJPanel" "MyCanvasEventListener")
(JR.inheritStatics "WorkAreaJPanel" "EventListener")
(JR.inheritStatics "WorkAreaJPanel" "Runnable")


(JR.classPackage "WorkAreaJPanel" "org.allbinary.graphics.j2me.workarea")

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1 (KeyAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_keyTyped_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_keyPressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

(JR.defmethod jm_keyReleased_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 2) this l_evt))

