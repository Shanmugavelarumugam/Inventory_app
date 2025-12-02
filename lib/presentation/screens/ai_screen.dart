import 'package:flutter/material.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<AIMessage> _messages = [];
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();

  // Enhanced color palette
  final Color primaryBlue = const Color(0xFF1A5BC8);
  final Color primaryDarkBlue = const Color(0xFF0A32B8);
  final Color accentColor = const Color(0xFF6FD4FF);
  final Color backgroundColor = const Color(0xFFF8F9FA);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF212529);
  final Color textSecondary = const Color(0xFF6C757D);
  final Color successColor = const Color(0xFF4CAF50);
  final Color warningColor = const Color(0xFFFF9800);
  final Color errorColor = const Color(0xFFF44336);

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    _messages.add(
      AIMessage(
        text:
            "Hello! I'm your Inventory AI Assistant. I can help you with:\n\n"
            "📊 Stock analysis and predictions\n"
            "📈 Sales trend insights\n"
            "🛍️ Inventory optimization\n"
            "⚠️ Low stock alerts\n"
            "💡 Product recommendations\n\n"
            "What would you like to know about your inventory?",
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
    _scrollToBottom();
  }

  void _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    // Add user message
    setState(() {
      _messages.add(
        AIMessage(text: text, isUser: true, timestamp: DateTime.now()),
      );
      _messageController.clear();
      _isLoading = true;
    });

    _scrollToBottom();

    // Simulate AI thinking
    await Future.delayed(const Duration(milliseconds: 800));

    // Add AI response
    setState(() {
      _messages.add(
        AIMessage(
          text: _generateAIResponse(text),
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
      _isLoading = false;
    });

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _generateAIResponse(String userMessage) {
    final message = userMessage.toLowerCase();

    if (message.contains('stock') || message.contains('inventory')) {
      return "📦 **Inventory Overview**\n\n"
          "• **Total Products**: 1,247 items\n"
          "• **Low Stock**: 23 items need attention\n"
          "• **Fast Moving**: 45 high-demand items\n"
          "• **Stock Value**: \$84,752\n\n"
          "💡 *Recommendation*: Review the 23 low stock items and consider reordering soon to avoid stockouts.";
    } else if (message.contains('sales') || message.contains('revenue')) {
      return "💰 **Sales Performance**\n\n"
          "• **Today's Sales**: \$2,847 📈 (+12%)\n"
          "• **This Week**: \$15,672 📈 (+8%)\n"
          "• **Top Product**: iPhone 14 Pro 🏆\n"
          "• **Average Order**: \$245\n\n"
          "💡 *Insight*: Sales are trending upward. Consider promoting accessories with phone purchases to increase average order value.";
    } else if (message.contains('predict') || message.contains('forecast')) {
      return "🔮 **Sales Forecast**\n\n"
          "• **Next Week**: \$18,200 (expected)\n"
          "• **At Risk**: AirPods Pro, Wireless Charger\n"
          "• **Stock Increase**: 15% recommended for accessories\n"
          "• **Seasonal Trend**: Electronics sales rising 📈\n\n"
          "💡 *Action*: Prepare for increased demand in electronics category.";
    } else if (message.contains('help') || message.contains('support')) {
      return "🛠️ **How I Can Help**\n\n"
          "📊 **Inventory Analysis** - Stock levels and optimization\n"
          "📈 **Sales Predictions** - Trend analysis and forecasting\n"
          "🛒 **Product Insights** - Performance and recommendations\n"
          "⚠️ **Stock Alerts** - Intelligent inventory monitoring\n"
          "💰 **Revenue Insights** - Financial performance analysis\n\n"
          "Try asking about specific products or request a detailed report!";
    } else if (message.contains('report') || message.contains('summary')) {
      return "📋 **Inventory Summary Report**\n\n"
          "🏪 **Overall Status**: Healthy\n"
          "📦 **Total SKUs**: 1,247\n"
          "💰 **Inventory Value**: \$84,752\n"
          "⚠️ **Low Stock Items**: 23\n"
          "🚀 **Fast Movers**: 45\n\n"
          "💡 *Key Insights*:\n"
          "• Electronics category performing well\n"
          "• Accessories have high turnover\n"
          "• Consider bulk ordering for top 10 products";
    } else {
      return "🤔 **I Understand Your Query**\n\n"
          "You're asking about \"$userMessage\". As your specialized inventory AI, I can provide:\n\n"
          "• **Real-time stock analysis** 📊\n"
          "• **Sales performance insights** 📈\n"
          "• **Inventory optimization tips** 🛠️\n"
          "• **Product movement analytics** 🔄\n\n"
          "Could you specify what particular aspect of inventory management you'd like to explore?";
    }
  }

  void _quickAction(String action) {
    _messageController.text = action;
    _sendMessage();
  }

  void _suggestedQuestion(String question) {
    _messageController.text = question;
    _sendMessage();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(isSmallScreen),
      body: Column(
        children: [
          _buildQuickActions(isSmallScreen),
          _buildSuggestedQuestions(isSmallScreen),
          Expanded(child: _buildChatArea()),
          _buildInputArea(isSmallScreen),
        ],
      ),
    );
  }

  AppBar _buildAppBar(bool isSmallScreen) {
    return AppBar(
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [primaryBlue, primaryDarkBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'AI Assistant',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
        ],
      ),
      backgroundColor: surfaceColor,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      centerTitle: false,
      actions: [
        _buildAppBarAction(Icons.analytics, 'Reports', _showReports),
        _buildAppBarAction(Icons.help_outline, 'Help', _showHelp),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildAppBarAction(IconData icon, String tooltip, VoidCallback onTap) {
    return IconButton(
      icon: Icon(icon, color: textPrimary),
      tooltip: tooltip,
      onPressed: onTap,
    );
  }

  Widget _buildQuickActions(bool isSmallScreen) {
    final quickActions = [
      QuickActionItem('📊 Stock Report', 'Get inventory summary', primaryBlue),
      QuickActionItem(
        '📈 Sales Trends',
        'View performance insights',
        successColor,
      ),
      QuickActionItem('⚠️ Low Stock', 'Check critical items', warningColor),
      QuickActionItem('💡 Suggestions', 'Get recommendations', accentColor),
    ];

    return Container(
      height: isSmallScreen ? 70 : 80,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: quickActions.length,
        itemBuilder: (context, index) {
          final action = quickActions[index];
          return _buildQuickActionItem(action, isSmallScreen);
        },
      ),
    );
  }

  Widget _buildQuickActionItem(QuickActionItem action, bool isSmallScreen) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _quickAction(action.title),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: action.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: action.color.withOpacity(0.2)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(action.emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 4),
                Text(
                  action.title,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 10 : 11,
                    fontWeight: FontWeight.w600,
                    color: action.color,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  action.subtitle,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 8 : 9,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestedQuestions(bool isSmallScreen) {
    final questions = [
      "What's my current stock value?",
      "Which products are low in stock?",
      "Show me sales trends for this month",
      "Give me inventory optimization tips",
    ];

    return Container(
      height: isSmallScreen ? 45 : 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: questions.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: ElevatedButton(
              onPressed: () => _suggestedQuestion(questions[index]),
              style: ElevatedButton.styleFrom(
                backgroundColor: surfaceColor,
                foregroundColor: primaryBlue,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: primaryBlue.withOpacity(0.1)),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 12 : 16,
                  vertical: 8,
                ),
              ),
              child: Text(
                questions[index],
                style: TextStyle(
                  fontSize: isSmallScreen ? 10 : 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChatArea() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [backgroundColor.withOpacity(0.8), backgroundColor],
        ),
      ),
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _messages.length + (_isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < _messages.length) {
            final message = _messages[index];
            return _buildMessageBubble(message);
          } else {
            return _buildTypingIndicator();
          }
        },
      ),
    );
  }

  Widget _buildMessageBubble(AIMessage message) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: message.isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) _buildAIAvatar(),
          Flexible(
            child: Container(
              margin: EdgeInsets.only(
                left: message.isUser ? 50 : 0,
                right: message.isUser ? 0 : 50,
              ),
              child: Material(
                elevation: 2,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(message.isUser ? 20 : 4),
                  bottomRight: Radius.circular(message.isUser ? 4 : 20),
                ),
                color: message.isUser ? primaryBlue : surfaceColor,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.text,
                        style: TextStyle(
                          color: message.isUser ? Colors.white : textPrimary,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            _formatTime(message.timestamp),
                            style: TextStyle(
                              color: message.isUser
                                  ? Colors.white.withOpacity(0.7)
                                  : textSecondary,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIAvatar() {
    return Container(
      width: 36,
      height: 36,
      margin: const EdgeInsets.only(right: 8, top: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [primaryBlue, primaryDarkBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
    );
  }

  Widget _buildTypingIndicator() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAIAvatar(),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildAnimatedTypingDot(0),
                _buildAnimatedTypingDot(1),
                _buildAnimatedTypingDot(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedTypingDot(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: primaryBlue.withOpacity(0.6),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildInputArea(bool isSmallScreen) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask about inventory, sales, or stock...',
                        hintStyle: TextStyle(
                          color: textSecondary,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                      maxLines: null,
                      onSubmitted: (_) => _sendMessage(),
                      style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.attach_file,
                      color: textSecondary,
                      size: 20,
                    ),
                    onPressed: _attachFile,
                  ),
                  IconButton(
                    icon: Icon(Icons.mic, color: primaryBlue, size: 20),
                    onPressed: _startVoiceInput,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: isSmallScreen ? 44 : 48,
            height: isSmallScreen ? 44 : 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [primaryBlue, primaryDarkBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: primaryBlue.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
  }

  void _showHelp() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildHelpSheet(),
    );
  }

  void _showReports() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildReportsSheet(),
    );
  }

  Widget _buildHelpSheet() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Assistant Guide',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Maximize your inventory management with AI-powered insights',
                    style: TextStyle(fontSize: 16, color: textSecondary),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView(
                      children: [
                        _buildHelpSection(
                          '📊 Inventory Analysis',
                          'Get detailed insights about your stock levels, inventory value, and optimization opportunities.',
                          Icons.analytics,
                        ),
                        _buildHelpSection(
                          '📈 Sales Predictions',
                          'Forecast sales trends, identify patterns, and make data-driven decisions.',
                          Icons.trending_up,
                        ),
                        _buildHelpSection(
                          '🛒 Product Insights',
                          'Understand product performance, customer preferences, and recommendation opportunities.',
                          Icons.shopping_bag,
                        ),
                        _buildHelpSection(
                          '⚠️ Smart Alerts',
                          'Receive proactive notifications about low stock, expiring items, and sales opportunities.',
                          Icons.notifications,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpSection(String title, String description, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryBlue, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportsSheet() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Available Reports',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                _buildReportItem(
                  'Inventory Summary',
                  'Complete stock overview',
                  Icons.inventory,
                ),
                _buildReportItem(
                  'Sales Analytics',
                  'Revenue and performance',
                  Icons.bar_chart,
                ),
                _buildReportItem(
                  'Stock Forecast',
                  'Future inventory needs',
                  Icons.timeline,
                ),
                _buildReportItem(
                  'Product Performance',
                  'Top and bottom items',
                  Icons.leaderboard,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportItem(String title, String subtitle, IconData icon) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: primaryBlue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right, color: textSecondary),
      onTap: () => _suggestedQuestion("Generate $title report"),
    );
  }

  void _attachFile() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('File attachment feature coming soon!'),
        backgroundColor: primaryBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _startVoiceInput() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Voice input feature coming soon!'),
        backgroundColor: primaryBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class AIMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AIMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class QuickActionItem {
  final String title;
  final String subtitle;
  final Color color;
  final String emoji;

  QuickActionItem(this.title, this.subtitle, this.color)
    : emoji = title.substring(0, title.indexOf(' '));
}
