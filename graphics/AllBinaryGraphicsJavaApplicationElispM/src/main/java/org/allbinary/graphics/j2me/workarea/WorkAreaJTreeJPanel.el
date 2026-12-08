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

(defclass WorkAreaJTreeJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_rootTreeNode :initform nil)
   (f_workAreaJTree :initform nil)
   (f_highlightedBasicArrayList :initform nil)
   (f_copyJMenuItem :initform nil)
   (f_deleteJMenuItem :initform nil)
   (f_itemJPopupMenu :initform nil)
   (f_itemJScrollPane1 :initform nil)
   (f_rotateJMenuItem :initform nil)
   (f_workAreaPropertiesJPanel :initform nil)))

    
(defun WorkAreaJTreeJPanel.jnew_1 (l_workAreaName)
  (let ((this (make-instance 'WorkAreaJTreeJPanel)))
    (WorkAreaJTreeJPanel.jinit_1 this l_workAreaName)
    this))

(defun WorkAreaJTreeJPanel.jinit_1 (this l_workAreaName)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_rootTreeNode) (DefaultMutableTreeNode.jnew_1 l_workAreaName))
        (jm_removeAll_0 (JR.lexicalField this 'f_workAreaPropertiesJPanel))
        (jm_updateTree_0 this)
        (setf (JR.lexicalField this 'f_highlightedBasicArrayList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this WorkAreaJTreeJPanel) l_treeNode)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_rootTreeNode) l_treeNode))))

    
(unless (fboundp 'jm_updateTree_0) (cl-defgeneric jm_updateTree_0 (this)))
(cl-defmethod jm_updateTree_0 ((this WorkAreaJTreeJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workAreaJTree) (JTree.jnew_1 (JR.lexicalField this 'f_rootTreeNode)))
        (jm_addMouseListener_1 (JR.lexicalField this 'f_workAreaJTree) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_workAreaJTreeMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_removeAll_0 (JR.lexicalField this 'f_workAreaPropertiesJPanel))
        (jm_add_1 (JR.lexicalField this 'f_workAreaPropertiesJPanel) (JR.lexicalField this 'f_workAreaJTree)))))

    
(JR.defmethod jm_getNode_1 ((this WorkAreaJTreeJPanel) l_treePathArray)
  (JR.overload (list
    (list (lambda ( l_treePathArray) 
  (let (l_basicArrayList l_index)
    (cl-block jreturn
        (setf l_basicArrayList (BasicArrayListD.jnew_0))
        (if (not (null l_treePathArray))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_treePathArray))
                    (cl-block jcontinue
                (jm_add_1 l_basicArrayList (jm_getNode_1 this (aref l_treePathArray l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_basicArrayList)))) (list "[L"))
    (list (lambda ( l_treePath) 
  (let (l_obj l_node)
    (cl-block jreturn
        (if (not (null l_treePath))
            (progn
            (setf l_obj (jm_getPath_0 l_treePath))
            (if (not (null l_obj))
                (progn
                (setf l_node (aref l_obj (JR.i32 (- (length l_obj) 1))))
                (cl-return-from jreturn l_node)))))
        (cl-return-from jreturn nil)))) (list "L:TreePath"))) l_treePathArray))

    
    
(unless (fboundp 'jm_deselectAll_0) (cl-defgeneric jm_deselectAll_0 (this)))
(cl-defmethod jm_deselectAll_0 ((this WorkAreaJTreeJPanel))
  (let (l_size l_node l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_highlightedBasicArrayList)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "size: " (JR.str l_size)) this "deselectAll")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_node (jm_get_1 (JR.lexicalField this 'f_highlightedBasicArrayList) l_index))
            (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DESELECT) l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 (JR.lexicalField this 'f_highlightedBasicArrayList)))))

    
(unless (fboundp 'jm_selectGraphicItem_1) (cl-defgeneric jm_selectGraphicItem_1 (this p1)))
(cl-defmethod jm_selectGraphicItem_1 ((this WorkAreaJTreeJPanel) l_node)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_highlightedBasicArrayList) l_node)
        (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_SELECT) l_node))))))

    
(unless (fboundp 'jm_removeGraphicItem_1) (cl-defgeneric jm_removeGraphicItem_1 (this p1)))
(cl-defmethod jm_removeGraphicItem_1 ((this WorkAreaJTreeJPanel) l_node)
  (let ()
    (cl-block jreturn
        (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DELETE) l_node))))))

    
(unless (fboundp 'jm_removeCanvas_1) (cl-defgeneric jm_removeCanvas_1 (this p1)))
(cl-defmethod jm_removeCanvas_1 ((this WorkAreaJTreeJPanel) l_node)
  (let ()
    (cl-block jreturn
        (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_DELETE) l_node))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this WorkAreaJTreeJPanel) l_treePath)
  (let (l_node l_parent)
    (cl-block jreturn
        (setf l_node (jm_getNode_1 this l_treePath))
        (if (not (null l_node))
            (progn
            (if (JR.instanceOf (jm_getUserObject_0 l_node) 'CanvasTreeLabel)
                (progn
                (jm_removeCanvas_1 this l_node))
                (progn
                (jm_removeGraphicItem_1 this l_node)))))
        (setf l_parent (jm_getParent_0 l_node))
        (jm_remove_1 l_parent l_node))))

    
(unless (fboundp 'jm_copy_0) (cl-defgeneric jm_copy_0 (this)))
(cl-defmethod jm_copy_0 ((this WorkAreaJTreeJPanel))
  (let (l_treePath)
    (cl-block jreturn
        (setf l_treePath (jm_getSelectionPath_0 (JR.lexicalField this 'f_workAreaJTree)))
        (jm_copy_1 this l_treePath)
        (jm_updateTree_0 this)
        (jm_expand_0 this)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_copy_1) (cl-defgeneric jm_copy_1 (this p1)))
(cl-defmethod jm_copy_1 ((this WorkAreaJTreeJPanel) l_treePath)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_getNode_1 this l_treePath))
        (if (not (null l_node))
            (progn
            (if (JR.instanceOf (jm_getUserObject_0 l_node) 'CanvasTreeLabel)
                (progn
                (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_DUPLICATE) l_node))))
                (progn
                (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_2 (MyGraphicItemEventService.jstatic_DUPLICATE) l_node))))))))))

    
(unless (fboundp 'jm_rotate_2) (cl-defgeneric jm_rotate_2 (this p1 p2)))
(cl-defmethod jm_rotate_2 ((this WorkAreaJTreeJPanel) l_treePath l_angle)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_getNode_1 this l_treePath))
        (if (not (null l_node))
            (progn
            (if (JR.instanceOf (jm_getUserObject_0 l_node) 'CanvasTreeLabel)
                (progn
                (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_3 (MyCanvasEventService.jstatic_ROTATE) l_angle l_node))))
                (progn
                (MyGraphicItemEventService.jm_fire_1 (MyGraphicItemEvent.jnew_1 (MyGraphicItemEventSource.jnew_3 (MyGraphicItemEventService.jstatic_ROTATE) l_angle l_node))))))))))

    
(unless (fboundp 'jm_getRootTreeNode_0) (cl-defgeneric jm_getRootTreeNode_0 (this)))
(cl-defmethod jm_getRootTreeNode_0 ((this WorkAreaJTreeJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rootTreeNode)))))

    
(unless (fboundp 'jm_expand_0) (cl-defgeneric jm_expand_0 (this)))
(cl-defmethod jm_expand_0 ((this WorkAreaJTreeJPanel))
  (let ()
    (cl-block jreturn
        (jm_expandRow_1 (JR.lexicalField this 'f_workAreaJTree) 0)
        (jm_expandRow_1 (JR.lexicalField this 'f_workAreaJTree) 1))))

    
(unless (fboundp 'jm_expand_1) (cl-defgeneric jm_expand_1 (this p1)))
(cl-defmethod jm_expand_1 ((this WorkAreaJTreeJPanel) l_treePath)
  (let ()
    (cl-block jreturn
        (jm_expandPath_1 (JR.lexicalField this 'f_workAreaJTree) l_treePath))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this WorkAreaJTreeJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_itemJPopupMenu) (JPopupMenu.jnew_0))
        (setf (JR.lexicalField this 'f_deleteJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_copyJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_rotateJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_itemJScrollPane1) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_workAreaPropertiesJPanel) (JPanel.jnew_0))
        (jm_addPopupMenuListener_1 (JR.lexicalField this 'f_itemJPopupMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn nil))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 this l_evt)))))) (JR.superInit "PopupMenuListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_deleteJMenuItem) "Delete")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_deleteJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_deleteJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_itemJPopupMenu) (JR.lexicalField this 'f_deleteJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_copyJMenuItem) "Copy")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_copyJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_copyJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_itemJPopupMenu) (JR.lexicalField this 'f_copyJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_rotateJMenuItem) "Rotate 45*")
        (jm_addMouseListener_1 (JR.lexicalField this 'f_rotateJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_rotateJMenuItemMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_itemJPopupMenu) (JR.lexicalField this 'f_rotateJMenuItem))
        (jm_setLayout_1 this (GridLayout.jnew_2 1 1))
        (jm_addMouseListener_1 (JR.lexicalField this 'f_workAreaPropertiesJPanel) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_workAreaPropertiesJPanelMousePressed_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_setLayout_1 (JR.lexicalField this 'f_workAreaPropertiesJPanel) (GridLayout.jnew_2 1 0))
        (jm_setViewportView_1 (JR.lexicalField this 'f_itemJScrollPane1) (JR.lexicalField this 'f_workAreaPropertiesJPanel))
        (jm_add_1 this (JR.lexicalField this 'f_itemJScrollPane1)))))

    
(unless (fboundp 'jm_rotateJMenuItemMousePressed_1) (cl-defgeneric jm_rotateJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_rotateJMenuItemMousePressed_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let (l_treePath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_treePath (jm_getSelectionPath_0 (JR.lexicalField this 'f_workAreaJTree)))
            (jm_rotate_2 this l_treePath 45)
            (jm_updateTree_0 this)
            (jm_expand_0 this)
            (jm_repaint_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "rotateJMenuItemMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_workAreaJTreeMousePressed_1) (cl-defgeneric jm_workAreaJTreeMousePressed_1 (this p1)))
(cl-defmethod jm_workAreaJTreeMousePressed_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let (l_selectedTreePathArray l_list l_defaultMutableTreeNode l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_selectedTreePathArray (jm_getSelectionPaths_0 (JR.lexicalField this 'f_workAreaJTree)))
            (setf l_list (jm_getNode_1 this l_selectedTreePathArray))
            (if (> (jm_size_0 l_list) 0)
                (progn
                (if (eq (logand (jm_getModifiers_0 l_evt) (slot-value l_evt 'f_BUTTON3_MASK)) (slot-value l_evt 'f_BUTTON3_MASK))
                    (progn
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (length l_selectedTreePathArray))
                            (cl-block jcontinue
                        (setf l_defaultMutableTreeNode (jm_get_1 l_list l_index))
                        (if (JR.instanceOf (jm_getUserObject_0 l_defaultMutableTreeNode) 'CanvasTreeLabel)
                            (progn
                            (jm_show_3 (JR.lexicalField this 'f_itemJPopupMenu) this (jm_getX_0 l_evt) (jm_getY_0 l_evt)))
                            (progn
                            (jm_show_3 (JR.lexicalField this 'f_itemJPopupMenu) this (jm_getX_0 l_evt) (jm_getY_0 l_evt)))))
                            (setf l_index (JR.i32 (+ l_index 1))))))))
                (if (eq (logand (jm_getModifiers_0 l_evt) (slot-value l_evt 'f_BUTTON1_MASK)) (slot-value l_evt 'f_BUTTON1_MASK))
                    (progn
                    (jm_deselectAll_0 this)
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (length l_selectedTreePathArray))
                            (cl-block jcontinue
                        (setf l_defaultMutableTreeNode (jm_get_1 l_list l_index))
                        (if (JR.instanceOf (jm_getUserObject_0 l_defaultMutableTreeNode) 'CanvasTreeLabel)
                            (progn
                            (MyCanvasEventService.jm_fire_1 (MyCanvasEvent.jnew_1 (MyCanvasEventSource.jnew_2 (MyCanvasEventService.jstatic_SELECT) l_defaultMutableTreeNode))))
                            (progn
                            (jm_selectGraphicItem_1 this l_defaultMutableTreeNode))))
                            (setf l_index (JR.i32 (+ l_index 1))))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "workAreaJTreeMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1) (cl-defgeneric jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 (this p1)))
(cl-defmethod jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_itemJPopupMenuPopupMenuWillBecomeVisible_1) (cl-defgeneric jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 (this p1)))
(cl-defmethod jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_copyJMenuItemMousePressed_1) (cl-defgeneric jm_copyJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_copyJMenuItemMousePressed_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_copy_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "copyJMenuItemMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteJMenuItemMousePressed_1) (cl-defgeneric jm_deleteJMenuItemMousePressed_1 (this p1)))
(cl-defmethod jm_deleteJMenuItemMousePressed_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let (l_selectedTreePathArray l_treePath l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_selectedTreePathArray (jm_getSelectionPaths_0 (JR.lexicalField this 'f_workAreaJTree)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_selectedTreePathArray))
                    (cl-block jcontinue
                (setf l_treePath (aref l_selectedTreePathArray l_index))
                (jm_remove_1 this l_treePath)
                (jm_updateTree_0 this)
                (jm_expand_0 this)
                (jm_repaint_0 this))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "deleteJMenuItemMousePressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_workAreaPropertiesJPanelMousePressed_1) (cl-defgeneric jm_workAreaPropertiesJPanelMousePressed_1 (this p1)))
(cl-defmethod jm_workAreaPropertiesJPanelMousePressed_1 ((this WorkAreaJTreeJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "WorkAreaJTreeJPanel" "JPanel")


(JR.classPackage "WorkAreaJTreeJPanel" "org.allbinary.graphics.j2me.workarea")

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_1 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2 (PopupMenuListener) ((jcallbacks :initform [])))
(JR.defmethod jm_popupMenuCanceled_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_popupMenuWillBecomeInvisible_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

(JR.defmethod jm_popupMenuWillBecomeVisible_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 2) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_3 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_4 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_5 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_6 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mousePressed_1 ((this JAnonymous_org_allbinary_graphics_j2me_workarea_WorkAreaJTreeJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

